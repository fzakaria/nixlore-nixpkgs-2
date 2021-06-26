From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hikari: Build with wlroots 0.14
Date: Sat, 26 Jun 2021 14:26:40 +0000
Message-ID: <128122.rc659174243@nixpkgs.nixlore.dev>
In-Reply-To: <128122.rc659170511@nixpkgs.nixlore.dev>
References: <128122@nixpkgs.nixlore.dev> <128122.rc659170511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128122#discussion_r659174243
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hikari/default.nix b/pkgs/applications/window-managers/hikari/default.nix
> @@ -23,6 +23,15 @@ stdenv.mkDerivation {
>      sha256 = "0vxwma2r9mb2h0c3dkpvf8dbrc2x2ykhc5bb0vd72sl9pwj4jxmy";
>    };
>  
> +  patches = [
> +    # To fix the build with wlroots 0.14.0:
> +    (fetchpatch {
> +      url = "https://cgit.freebsd.org/ports/plain/x11-wm/hikari/files/patch-wlroots-0.14?id=f2820b6cc2170feef17989c422f2cf46644a5b57";

Yes, that isn't ideal but the patch isn't upstream yet and hub.darcs.net doesn't seem to allow fetching "normal" patches.
The content behind the URL should be stable though, cgit.freebsd.org is a trusted source (IMO), and Jan Beich writes most of these patches for wlroots changes anyway (and usually submits them upstream).
