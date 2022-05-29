From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: 3.2.2 -> 3.3.2
Date: Sun, 29 May 2022 02:14:37 +0000
Message-ID: <175080.rc884199706@nixpkgs.nixlore.dev>
In-Reply-To: <175080.rc884197435@nixpkgs.nixlore.dev>
References: <175080@nixpkgs.nixlore.dev> <175080.rc884197435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175080#discussion_r884199706
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -37,64 +39,39 @@
> [...]
>  let
> +  luajit52 = luajit.override { enable52Compat = true; };
>    inherit (lib) optional;
>  in
>  stdenv.mkDerivation rec {
>    pname = "aegisub";
> -  version = "3.2.2";
> +  version = "3.3.2.20220513";

I figured it made sense given that's the date of the Git commit being used. However, looking over my changes after reading this comment made me realize that using the latest Git actually was unnecessary; it's back to 3.3.2 (with the `no-git.patch` applied) now.
