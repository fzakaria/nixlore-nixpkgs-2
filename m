From: "Istvan91" <Istvan91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Tue, 01 Feb 2022 21:01:24 +0000
Message-ID: <156858.c1027282294@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1027282294
X-GitHub-Login: Istvan91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr:
- if systemd is compiled with polkit, some logind features have a some "hard" dependency on polkit
- polkit-less GUI is not really possible without two systemd packages (i wouldn't consider SUID as an accaptable solution)
- it is feasible to support polkit-less server/headless installation with systemd and compiled in polkit support (i think this PR does already a lot towords that goal)
- making polkit forcefully mandatory seems misguided to me

> > because systemd seems to handle missing polkit at runtime just fine.
> 
> We have multiple tests that prove this wrong. This should be considered a systemd bug (unless it's due to our patches, configuration, etc.) but that doesn't automatically make it go away. Someone has to investigate it and report it to upstream.

Your expectation of "it should work" is wrong: systemd/logind *does* handle a missing polkit dependency gracefully: Access Denied for everything. Since polkit is basically systemd's only way for privilege escalation, that is the only sane behavior. Otherwise you could gain privileges via systemd/logind if the polkit service down. (You can't just allow everyone to do everything when your authorization server is down, or the case we are talking about: not installed)

So why does logind "just work" when it was compiled without polkit support? You've already found the relevant code in logind: it reads: "if polkit is disabled, we have absolutely no way to check your privileges, so we'll just hand them out to you". This is a rather ugly (insecure?) compromise to make graphical sessions work with logind and no polkit support  (to be fair: this is the default polkit rule).

> Sway does not require Polkit. Wayland does not require Polkit

sway/wayland does need some privileged permissions (i think the DRM stuff, but I'm not too informed about that), so we *do need* some kind of permission granting. Choice one of
- making the binaries SUID
- elogind with or without polkit support (I don't think that's possible on nixos?)
- (maybe some selinux magic or setcap could work?)
- logind without polkit support with a hardcoded permission grant
- logind with polkit support: dynamically handing out the necessary permissions via polkit rules, but denying the grant if the polkit.service is not available

So the last case it *does* have an indirect dependency on polkit: sway -> wlroots -> libseat -> logind (with polkit support) -> polkit. To re-iterate myself: The working logind-without-compiled-support-for-polkit case is imho more of an half-hearted compromise than a solution. What is definitely not a bug: to error out with access denied when your only means for privilege escalation is not unavailable. The (imho proper) solution is to just add polkit as dependency to wlroots based wms (and everything else that depends on logind).

I don't see any way to have polkit-less GUI systems without a "split" between systemd with polkit and systemd without polkit. Polkit-less servers on the other hand should be feasible: AFAICT this PR already does most (everything?) to achieve that. 

> This just creates unnecessary divergence between desktop and non-desktop NixOS systems. Having NixOS systems without polkit essentially forks NixOS

> Part of making a Linux distribution is making choices, and for NixOS one of those choices is that we use polkit, just like we use systemd, dbus, etc. I'm actually in favor of removing (or hiding) the security.polkit.enable option.
This is only true if systemd is compiled twice: with and without polkit support.

Assuming that we only support systemd with polkit support enabled (current status quo), polkit itself will still be optional for a lot (server/headless) installations. Except for some logind features there is nothing i'm aware of in systemd (with polkit support) which *really* needs polkit.
In this case there is no notable divergence between desktop and non-desktop NixOS systems. It is pointless to install polkit on systems if nothing will ever use it. The only notable difference is the missing permission prompt from systemctl et. al.

Setting `services.polkit.enable = false` by default and having the necessary packages (which depend on logind) enable it themselves is reasonable. Leaving `services.polkit.enable = true` is equally valid, but removing or hiding the `services.polkit.enable` option seems misguided to me.

Pretty much all applications (excluding the logind ones) can deal with missing/unavailable polkit: It is almost the same as a permission deny, and if they misbehave anyway, it is an upstream bug and shouldn't be treated differently than any other upstream bug. I don't think this should be factored into the decision about the support for polkit-less installations.

The actual question is whether the effort to identify and keep track of all the services which require polkit (optionally or in case of logind dependencies mandatory) is worth of making polkit optional. AFAICT most packages (which do not depend on polkit via logind) already keep indirectly track of the polkit dependency by adding polkit rules if `services.polkit.enable = true`. I think practically only the packages depending on logind need to be identified. Packages which require polkit as an optional dependency, seem to explicitly configure it already.
