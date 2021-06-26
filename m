From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hikari: Build with wlroots 0.14
Date: Sat, 26 Jun 2021 13:51:59 +0000
Message-ID: <128122.rc659170511@nixpkgs.nixlore.dev>
In-Reply-To: <128122.patch.7e0e95b77634@nixpkgs.nixlore.dev>
References: <128122@nixpkgs.nixlore.dev> <128122.patch.7e0e95b77634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128122#discussion_r659170511
X-GitHub-Login: jpotier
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

The patch is fetched for a third-party, and not upstream directly. What the reasoning behind this? As is, it is not obvious why one should do so.
