From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Sun, 16 Apr 2023 22:33:29 +0000
Message-ID: <226489.rc1168042265@nixpkgs.nixlore.dev>
In-Reply-To: <226489.patch.81f75f95692e@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.patch.81f75f95692e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168042265
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -6,7 +6,7 @@ deployAndroidPackage {
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
>    buildInputs = lib.optional (os == "linux") (
> -      (with pkgs; [ glibc freetype fontconfig fontconfig.lib])
> +      (with pkgs; [ glibc freetype fontconfig fontconfig.lib stdenv.cc.cc ])

Is there a shorter reproducing expression than "[Try to rebuild with my system configuration](https://github.com/NixOS/nixpkgs/issues/226357)"?

I *think* you should be able to use `stdenv.cc.cc.libgcc or null` here, but I can't test it because I don't quite know how to reproduce the bug (without rebuilding all of @NotAShelf's NixOS install).
