From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: set service type to `notify`"
Date: Sat, 22 Jul 2023 16:35:59 +0000
Message-ID: <244843.c1646625909@nixpkgs.nixlore.dev>
In-Reply-To: <244843@nixpkgs.nixlore.dev>
References: <244843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244843#issuecomment-1646625909
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, reverts are fine whenever they break something because they were merged hastily.
> 
> With all due respect, I have to disagree here:
> 
> * the new version was running on _at least_ my infra for a few days
> * there was _no_ indication from CI that something's off
> * I'm pretty sure that I wasn't even really aware of the situation: just checked, I'm not subscribed to the init PR ([forgejo: init at 1.18.0-rc1-1 #207796](https://github.com/NixOS/nixpkgs/pull/207796)) and I've seen an alternative PR earlier which also added a new module (I _think_ I've seen that the tests were recycled somehow, but I haven't payed close attention here, because I'm not a forgejo maintainer)

Ma27, I think you do a great job and I believe you very well tested the Gitea part, I think what is important to see here is how Forgejo maintainers feels regarding the whole situation.

A PR was opened to bump the Gitea version, this is usually fine as long as it does not touch the Gitea module as it was decided in https://github.com/NixOS/nixpkgs/pull/210790#pullrequestreview-1249115932 by @SuperSandro2000 to not share the module. Moving on, you introduced 2 days ago the change that caused this breakage here: https://github.com/NixOS/nixpkgs/pull/243883#issuecomment-1644559805 and it was merged yesterday after an approval 3 hours after.

This is a premature merge from the views of Forgejo maintainers and a frustrating one because they are not put in reviewers list, they have to actively monitor any change and they don't necessarily proactively set code owners to get pinged.

Now, I can agree there is a communication problem lurking, but from end-users perspective, those changes could have led to more problematic issues. This is why I qualify this as a premature merge and one that is usually reverted as soon as possible because it also reduce the breakage until all stakeholders can discuss and figure out a path forward.

The whole problem with "something in CI is off" is hard to use as an argument when ofborg is broken and I believe you when you say you were not aware of the situation.

Again, no offense — you are doing, in my opinion and experience, an amazing job, nevertheless, I sympathize with @emilylange here who can be understandably unhappy with the whole situation and this is not your "fault" per-se.
So please do not take this personally.

> > @Ma27 is it okay for you if we proceed with this revert and then we follow up with the split, then revert the revert?
> 
> Go for it.
> 
> Me being unhappy with the situation is not a reason to let forgejo admins suffer (considering that we have a workaround that is OK and also quite trivial) sweat_smile
> 
> However, for the future we should do some things differently:
> 
> * it should be made sure that on CI runs both forgejo and gitea get tested as long as parts of the module are shared
> * I'd like to see a "forgejo-fixup.nix" (or something similar) that basically makes sure that forgejo works fine (e.g. `systemd.services.gitea.serviceConfig.Type = mkIf (cfg.package.pname == "forgejo") (mkForce "simple")` - just as an example) that should be maintained by the forgejo maintainers.
> 
> Also, I don't really have the time (nor am I really interested in investing time into _forks_ of the software I use), so I'm not up for the job I'm afraid.

Let's do a complete split up as it should have happened in that previous PR I mentioned so that both maintainers will not have to interact directly in the same environment.

To all stakeholders: feel free to put load on me to coordinate the split-up/reviews/etc. I want to ensure that everything goes smoothly for everyone and so we can move on.
