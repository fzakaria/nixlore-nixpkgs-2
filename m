From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: FreeBSD patchset 3.1.13_3, critical fix
Date: Tue, 01 Nov 2022 22:31:49 +0000
Message-ID: <196933.rc1010962680@nixpkgs.nixlore.dev>
In-Reply-To: <196933.patch.9e308ad4ea67@nixpkgs.nixlore.dev>
References: <196933@nixpkgs.nixlore.dev> <196933.patch.9e308ad4ea67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196933#discussion_r1010962680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -1,14 +1,15 @@
> [...]
> +, fetchpatch }:
>  
>  stdenv.mkDerivation rec {
>    pname = "netatalk";
> -  version = "3.1.13";
> +  release = "3.1.13";
> +  patch = "3";
> +  version = "${release}_${patch}";

Why do we differentiate this? patch or version is never used, only release.
