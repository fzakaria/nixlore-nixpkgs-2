From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: set service type to `notify`"
Date: Sat, 22 Jul 2023 16:19:28 +0000
Message-ID: <244843.c1646622491@nixpkgs.nixlore.dev>
In-Reply-To: <244843@nixpkgs.nixlore.dev>
References: <244843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244843#issuecomment-1646622491
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, reverts are fine whenever they break something because they were merged hastily.

With all due respect, I have to disagree here:
* the new version was running on _at least_ my infra for a few days
* there was _no_ indication from CI that something's off
* I'm pretty sure that I wasn't even really aware of the situation: just checked, I'm not subscribed to the init PR (https://github.com/NixOS/nixpkgs/pull/207796) and I've seen an alternative PR earlier which also added a new module (I _think_ I've seen that the tests were recycled somehow, but I haven't payed close attention here, because I'm not a forgejo maintainer)

> @Ma27 is it okay for you if we proceed with this revert and then we follow up with the split, then revert the revert?

Go for it.

Me being unhappy with the situation is not a reason to let forgejo admins suffer (considering that we have a workaround that is OK and also quite trivial) :sweat_smile: 

However, for the future we should do some things differently:
* it should be made sure that on CI runs both forgejo and gitea get tested as long as parts of the module are shared
* I'd like to see a "forgejo-fixup.nix" (or something similar) that basically makes sure that forgejo works fine (e.g. `systemd.services.gitea.serviceConfig.Type = mkIf (cfg.package.pname == "forgejo") (mkForce "simple")` - just as an example) that should be maintained by the forgejo maintainers.

Also, I don't really have the time (nor am I really interested in investing time into _forks_ of the software I use), so I'm not up for the job I'm afraid.
