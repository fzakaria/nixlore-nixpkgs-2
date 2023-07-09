From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:19:55 +0000
Message-ID: <217428.rc1257463339@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257463339
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -27,7 +27,9 @@ let
>    # https://gitlab.gnome.org/GNOME/libxml2/-/commit/b706824b612adb2c8255819c9a55e78b52774a3c
>    # This case is encountered "temporarily" during stdenv bootstrapping on darwin.
>    # Beware that the old version has known security issues, so the final set shouldn't use it.
> -  oldVer = python.pname == "python3-minimal";
> +  oldVer =
> +    (pythonSupport || stdenv.isDarwin) # testing for isDarwin only to avoid mass rebuild (stdenv contains libxml2)

Just target staging.
