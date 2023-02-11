From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 18:41:18 +0000
Message-ID: <215551.rc1103678502@nixpkgs.nixlore.dev>
In-Reply-To: <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103678502
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +, fetchFromGitLab
> +, makeWrapper
> +, meson
> +, ninja
> +, pkg-config
> +, cmake
> +, openssl
> +, enableLibnbd ? stdenv.isLinux, libnbd

isLinux is likely correct now, but I think a better way woul be to add the
dependency dynanically if a libnbd nix package is available for the target.
But I think it is good enough for now.
