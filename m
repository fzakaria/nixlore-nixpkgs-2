From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: add runtime dependency of clipboard commands
Date: Tue, 19 Jul 2022 16:01:21 +0000
Message-ID: <182011.c1189241830@nixpkgs.nixlore.dev>
In-Reply-To: <182011@nixpkgs.nixlore.dev>
References: <182011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182011#issuecomment-1189241830
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it’s naive, but that’s the [behavior](https://github.com/saulpw/visidata/blob/v2.8/visidata/clipboard.py#L11-L22) of the application. For what it’s worth, `xclip` does appear to work in [my](https://gitlab.com/Andrew/configuration/-/blob/4decb78d313146b5f6785ff4093baeb05474ae29/common/nixos.nix#L200-203) Wayland GNOME environment.

The other case worth considering is non-graphical environments, and whether the extra dependency (or `visidata.override { xclip = null; }`) is unacceptably burdensome there.

If we wanted to get into more elaborate packaging, [`pass`](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/tools/security/pass/default.nix) might be a useful example/precedent.
