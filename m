From: "nikolaiam" <nikolaiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Tue, 17 Aug 2021 06:24:27 +0000
Message-ID: <107233.c900027834@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-900027834
X-GitHub-Login: nikolaiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant, ran into this issue yesterday! Thanks everyone for the workarounds.

> @maralorn showed me that the following allows Zoom sharing on Gnome+Wayland to work:
> 
> ```nix
>     zoom = pkgs.zoom-us.overrideAttrs (old: {
>       postFixup = old.postFixup + ''
>         wrapProgram $out/bin/zoom-us --unset XDG_SESSION_TYPE
>       '';});
> ```

This doesn't seem to enable even the single-application-window sharing for me, just removes the error message. Any pointers on how to feed a fake os-release file for zoom?
