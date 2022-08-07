From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.sway: add a package option
Date: Sun, 07 Aug 2022 10:15:23 +0000
Message-ID: <185157.r1064400582@nixpkgs.nixlore.dev>
In-Reply-To: <185157@nixpkgs.nixlore.dev>
References: <185157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185157#pullrequestreview-1064400582
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we should spend more thoughts on this before we merge a suboptimal solution (it doesn't have to be perfect but it should be good enough).
We used to intentionally omit the `package` option as it was discouraged in the past but IIRC it's considered fine now. However, so far a `package` option wasn't needed. But IIRC someone else also wanted one to bypass the Sway wrapper (which would be a bit difficult with the way this is currently implemented).

I also think this shouldn't be required for home-manager. I once attempted to resolve some issues with them but IIRC all of my suggestions have been ignored.

Anyway, I had a very brief look at https://discourse.nixos.org/t/sway-nixos-home-manager-conflict/20760:
> If I keep it, the nixos package overrides my sway-wm package overrides in home-manager.
I’m running home-manager in standalone mode.

Doesn't home-manager use `$PATH`? If so the directory with the home-manager binaries should simply come before the Nix(OS) binaries - at least that would seem natural to me...

However, that comment also mentions GDM, which could certainly be an issues (but display managers like GDM are basically unsupported anyway (by Sway upstream and us) as they cause lots of unnecessary issues).
Edit: But `share/wayland-sessions/sway.desktop` already LGTM as well:
```
[Desktop Entry]
Name=Sway
Comment=An i3-compatible Wayland compositor
Exec=sway
Type=Application
```
