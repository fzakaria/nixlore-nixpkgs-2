From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 02 Feb 2022 19:18:48 +0000
Message-ID: <156858.c1028277048@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1028277048
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your expectation of "it should work" is wrong

Yes, I could've known better but I wrote that before I looked at the code and it was based on that excerpt:
> Various systemd components will now bypass polkit checks for root and otherwise handle properly if polkit is not found to be around. This should fix most issues for polkit-less systems. Quite frankly this should have been this way since day one. It is absolutely our intention to make systemd work fine on polkit-less systems, and we consider it a bug if something does not work as it should if polkit is not around.

> "if polkit is disabled, we have absolutely no way to check your privileges, so we'll just hand them out to you"

For the case where polkit does the same, by default, as you mention.

https://github.com/systemd/systemd/blob/5c10b983506c782ef2f2a72aae1d6713940574a7/src/login/org.freedesktop.login1.policy#L405-L413

> sway/wayland does need some privileged permissions (i think the DRM stuff, but I'm not too informed about that), so we do need some kind of permission granting.

Sure. My point was just that they do not require or depend (code-wise) on Polkit.

> So the last case it does have an indirect dependency on polkit

That's the issue I'm talking about, yes.

> The (imho proper) solution is to just add polkit as dependency to wlroots based wms (and everything else that depends on logind).

THIS is the problem (that last part). We're not talking about wlroots or Wayland here. This "regression" isn't specific to them. It (potentially) affects every desktop system.

> I don't see any way to have polkit-less GUI systems without a "split" between systemd with polkit and systemd without polkit.
> Polkit-less servers on the other hand should be feasible: AFAICT this PR already does most (everything?) to achieve that.

Agreed. The problem is that this PR seems to focus on servers but the change isn't limited to them (via something like a server profile).

> Setting services.polkit.enable = false by default and having the necessary packages (which depend on logind) enable it themselves is reasonable.

One problem is that we have a lot of software (probably mainly Wayland compositors) that doesn't come with a NixOS module (e.g. River). To me it seems unlikely that we'll catch all cases so at least some regressions/breakage will be left (might be acceptable though but I don't want to encourage regressions).

> The actual question is whether the effort to identify and keep track of all the services which require polkit (optionally or in case of logind dependencies mandatory) is worth of making polkit optional.

Agreed. That should be time consuming, difficult to test/verify, and currently it looks like there isn't enough motivation (which is why a server profile or workaround might be better for now).

> I think practically only the packages depending on logind need to be identified.

Our tests would hopefully catch other important cases (e.g. it might be required for `networking.hostName = "";` but I forgot how that was implemented). It would certainly seem wise though to look through the systemd source-code to avoid surprises.

Anyway tl;dr: I like the idea behind this PR (especially disabling polkit on servers) but it seems like a (over)reaction to the recent polkit CVEs instead of a carefully considered / thought through approach (which is why I felt obliged to interject and spoil the fun as I've seen too many PRs like this that got merged too fast and caused severe regressions that annoyed users).

PS: I'm sorry if something sounds aggressive/offensive or is wrong. I just wrote this down very quickly due to lack of time/priority as some of my earlier statements may have come off wrong.
