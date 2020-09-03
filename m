From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fpc: 3.0.4 -> 3.2.0, add support for aarch64-linux
Date: Thu, 03 Sep 2020 13:18:28 +0000
Message-ID: <97006.rc482970282@nixpkgs.nixlore.dev>
In-Reply-To: <97006.rc482960599@nixpkgs.nixlore.dev>
References: <97006@nixpkgs.nixlore.dev> <97006.rc482960599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97006#discussion_r482970282
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ddrescueview/default.nix b/pkgs/tools/system/ddrescueview/default.nix
> @@ -1,20 +1,24 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> -  name = "ddrescueview-0.4alpha3";
> +let
> +  versionBase = "0.4";
> +  versionSuffix = "alpha4";
> +in stdenv.mkDerivation rec {
> +  pname = "ddrescueview";

No. As I said in the PR description, `ddrescueview` would be broken by the fpc update and the update fixes it. The `ultrastardx` update is not strictly necessary (the patch would also apply to the old version), but why not do it while I'm at it.
