From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 17:09:28 +0000
Message-ID: <256472.c1729980278@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729980278
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I obviously do not know whether that what delroth's objection there, but at least what I understood was that asked for the tests to be separate; when I asked for confirmation on doing so, I was called dismissive and told they were disengaging, but I still separated the testsuites.
> Again, I never expected delroth to put in work for sudo-rs support. I would have been entirely find being told “I don't care, just keep our testsuites separate” or such.

Citing from the original comment:

> In general, I signed up to maintain sudo, not sudo-rs. I don't use sudo-rs, I'm not planning to, so I can't properly test future changes to unit tests and such.
> **Tying together the NixOS implementations and tests** for sudo and sudo-rs means that maintainers for both need to care about both. That's currently not the case, at least from my side. To me, this is just extra complexity you're pushing onto me in the future.
> If sudo-rs was properly compatible with what it claims to be replacing, maybe that would be a different story. As it is, it's not, and it shows in the size of the diff here.

Emphasis mine.

From the very start, delroth only asked about separating everything, then you answered https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1721646219 <- this was interpreted as being dismissive of the initial request, especially in presence of the clarification from Ma27 ; with **known examples** (Forgejo/Gitea).

Then someone explained it again to you in https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1723348529
and you answered https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1723999867

> It wasn't ignored, I couldn't understand the comment (“where did buildPackages go,” nothing else), and delroth chose never to clarify.

It is an unfortunate situation, but in general, please consider asking for extra folks who may know about it.

> Some people apparently read that as “being dismissive,” but that was absolutely not the intent. I am neither a native English speaker, nor neurotypical enough to express dismissal this way; if I'm asking someone to clarify, or if I tell them something is a workaround for a bug in NixOS' test driver, I literally only mean that.

This is completely fine and everyone has the right to not be able to express everything properly, the issue here is that things were steamrolled and now a lot of folks are pulled in to untangle this.

> Agreed. The interaction in that PR has been a significant burden on me as well (in terms of time and spoons), had a very negative impact on my health both mental and physical, and made me reconsider contributing to nixpkgs at all.

I strongly apologize for this. I think it goes both ways and the biggest problem here, IMHO, is time. No one is really at fault except for being too busy / overworked and focused on a lot of issues at the same time, delroth disengaged because they probably didn't feel in capacity of dealing with this.

In those situations, taking the time to say: please take the time to review and let's reach a compromise, is a much much much better way to arrive to a satisfying outcome for everyone.

> I do not know why I am being told I think that, but please just stop telling people what their own thoughts are. If there is something that would cause sudo's maintainership more work, just say what the issue is.

Apologies for that, I think there are very big miscommunications and understanding issues which does not help anyone's case here.

Let's move on to getting out of this.

---

> So, as far as I can see there are at least 2 ways forward from here:

> - I accept https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1721312629 and take up maintainership of the sudo drv in addition to the sudo module;
> - whatever issue in communication between delroth and I is resolved, I continue to maintain the sudo module and care for compatibility with both implementations;
> - as @mkg20001 started in https://github.com/NixOS/nixpkgs/pull/256491, we use similar-but-divergent modules for sudo and sudo-rs, and maybe unify them again later.

Let's go for (3), but I don't expect the modules to be unified at any point in time and without express consent from sudo maintainers.

> As I stated before, I am not in favour of (3) because it will be burdensome for users:

> extent nixos modules inject extra configuration in security.sudo (rules or extraConfig) so either:
> users would have to manually duplicate what the modules they use already do;
> those modules would have to set things under both security.sudo and security.sudo-rs, causing confusion for users when a module doesn't do that;
> or the sudo-rs module reads from security.sudo.*, so both modules are still coupled in the end.

That's a non-concern, sudo and sudo-rs are two different things, at the moment. Users **will have** to duplicate and that's fine.

> the future removal of sudo-rs' module (if it happens at all) would be a breaking change for its users.

That's a non-concern, sudo-rs can disappear if it has to disappear, like sudo can disappear if it has to disappear.

We have the knobs to handle what you mentioned, and I prefer working on maintenance sustainability rather than user-friendliness for this type of stuff.

Also, I don't think (1) should be regarded as a solution, if anything this is a maintainer throwing the gauntlet and I don't like this and this is not something we want to encourage in the future.

---

Again, moving on. Either, we merge this PR and you can restart from zero whatever you want, or we go with (3) in a reasonable timeline.

You have to remember that reverting PRs is not a big deal if they break stuff, you can always resubmit and work on your stuff when it's ready. But if you think of users, I guess you should remember that every minute we spend talking about this and not reverting those changes are minutes where a user will encounter a failed build because this PR regressed actual features.
