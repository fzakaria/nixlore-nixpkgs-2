From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 16 Aug 2024 01:26:07 +0000
Message-ID: <251598.c2292551798@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2292551798
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can kandim-provision operate on kanidm without your patch applied?

Yes it can. There's already a check in place that asserts a patched package is in use if any of the secret provisioning options are used.

> The only change I want is to move the provisioning to its own systemd unit. Other than that, I'm ready to merge this. Sorry to ask you to make one more change.
> I'd prefer this to be in an external systemd unit that is after and requires kanidm.service. Benefits include dedicated journal and ability to re-run it.

It took longer than expected to implement this, the decoupling proved to be more complex and problematic than anticipated. In theory, a oneshot service with `BindsTo` and `After` should be all that is needed, but this seems to have some edge cases:
- The service cannot be waited upon in test scripts unless we use `RemainsAfterExit=true` because `wait_for_unit` doesn't work with oneshot services which enter inactive state after completing.
- The service is not always started when activating a new system, even though we use `wantedBy = [ "multi-user.target" ]`. Running the test driver in interactive mode works, immediate mode doesn't. So this seems to be a hard-to-find timing issue. Sometimes it just isn't started, sometimes it is. The only workaround I found was to use `UpheldBy=kanidm.service` and `RemainsAfterExit=true` on the provisioning service, to tighten the coupling.
- Because changes to the provisioning script are not reliably picked up when switching configurations (seems to be related to oneshot services), we need two additional restart triggers on the main service. Restarting the main unit will force the bound-to provisioning to also restart.

I'm personally a bit uncomfortable with the amount of edge-cases I had to account for, because I don't fully understand why they are needed. The post-start script seemed a lot more straightforward and reliable to me, even though running the provisioning script manually is harder this way.

I'd prefer going back to ExecStartPost for that reason, because if any issues turn up later due to this decoupling I'm not sure I would be able to come up with a satisfying solution. Please double check if this is fine in case you want to keep it.
