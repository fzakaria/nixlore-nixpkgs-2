From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 12 Aug 2023 00:31:08 +0000
Message-ID: <245394.c1675567111@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1675567111
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to simply deprecate it instead of removing, even if IMHO has not a lot of value.

I totally see your point, both solutions are acceptable, I think. I was just wondering which way would be better, but it's totally up to you.

> Hm .. having a separate group for all (shared) secrets does sounds like a good idea, I think. Maybe even something like srhtservice (or _srhtservice?), where all separate users like gitsrht etc. are members?

The group hack was the least convoluted solution to the problem without having to modify the module, but maybe it's not the cleanest as an upstream technique. I would not assume that all services share the same subset of secrets, therefore we would violate the least-privilege/need-to-know principle by doing that. Since we're building chroot jails for all services, we might as well copy and chown the necessary secrets inside each jail upon service activation, letting the derivation of each Sourcehut service choose which secrets it wants. I think this can be delegated to some logic near the generators for their Systemd services and INI configurations. Since the (encrypted) secrets are kept under the Nix store and tied to the system derivation, any change of secrets would entail a change of inputs, triggering a rebuild of the jails and reload of the services, so we shouldn't have any problems with stale secrets, either.

Well then, I'm off to setup this `build` thing. User management, repo creation and push/pull all work as expected. I am not going to test the public registration and mailing subsystem anytime soon, though.
