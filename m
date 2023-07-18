From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 20:04:41 +0000
Message-ID: <235024.rc1267255503@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266059623@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266059623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1267255503
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclap-1.4/default.nix b/pkgs/development/libraries/tclap-1.4/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, fetchgit
> +, cmake
> +, doxygen
> +, python3
> +}:
> +stdenv.mkDerivation {
> +  pname = "tclap";
> +  version = "1.4-3feeb7b";

The official `1.4.0-rc1` tag doesn't have unit tests and is missing pkgconfig files. That is why I went with this slightly more recent version. If I use 1.4.0-rc1 I will have to apply patches similar to what this commit is providing. See here: https://github.com/mirror/tclap/compare/1.4.0-rc1..1.4

I will add a comment to that effect.
