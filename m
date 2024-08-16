From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 16 Aug 2024 12:14:06 +0000
Message-ID: <251598.c2293398897@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2293398897
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I wasn't expecting you to have so many issues. I've had luck in the past adding a post-service [oneshot on incus](https://github.com/NixOS/nixpkgs/blob/0da03f4801250961bc42d177711efaa4b79cec3e/nixos/modules/virtualisation/incus.nix#L395-L411). While that one is simpler since it runs as root, [the tests](https://github.com/NixOS/nixpkgs/blob/0da03f4801250961bc42d177711efaa4b79cec3e/nixos/tests/lxd/preseed.nix) haven't shown me any issues with it not working as expected.

I've had a look at incus-pressed and this is exactly what I tried too. This set of attributes (wantedBy, partOf, bindsTo, after, oneshot, RemainAfterExit) seems correct to me. Your tests run fine because you don't switch specializations. I only encounter issues when activating a new system, because either switch-to-configuration or systemd is not doing the correct thing here. My guess is that if you were to add incus-pressed to a system that is already running incus by setting `cfg.pressed` after the fact, the service would not be started when switching to the new configuration - assuming there is no configuration change to the main unit which would cause it to restart.

I know there are some issues with `PartOf` when restarts happen on the main unit while the added unit is still activating (https://github.com/systemd/systemd/issues/13841), but this should not be the case here. My best guess is that there's a bug in switch-to-configuration.pl or I misunderstand how systemd works here.
 
> If you want to pull it back to an ExecStartPost, go ahead and do so and we can just move forward.

I think that is the better choice for the time being, I've reverted the change. If we figure out what's the culprit later we can still update the unit in a separate PR. Should be a non-breaking change.

Thanks for your patience
