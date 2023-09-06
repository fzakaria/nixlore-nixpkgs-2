From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Wed, 06 Sep 2023 22:27:02 +0000
Message-ID: <227818.rc1317890853@nixpkgs.nixlore.dev>
In-Reply-To: <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev> <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#discussion_r1317890853
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -360,8 +383,9 @@ in with passthru; stdenv.mkDerivation {
>      "ac_cv_have_long_long_format=yes"
>      "ac_cv_have_size_t_format=yes"
>      "ac_cv_computed_gotos=yes"
> -    "ac_cv_file__dev_ptmx=yes"
> -    "ac_cv_file__dev_ptc=yes"
> +    # Both fail when building for windows, normally configure checks this by itself but on other platforms this is set to yes always.
> +    "ac_cv_file__dev_ptmx=${if stdenv.hostPlatform.isWindows then "no" else "yes"}"
> +    "ac_cv_file__dev_ptc=${if stdenv.hostPlatform.isWindows then "no" else "yes"}"

Removed the in-tree patch and did this instead.
