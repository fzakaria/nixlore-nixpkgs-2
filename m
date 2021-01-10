From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.10.12_=E2=86=92_0.10.13?=
Date: Sun, 10 Jan 2021 10:41:17 +0000
Message-ID: <105438.rc554547561@nixpkgs.nixlore.dev>
In-Reply-To: <105438.rc554527320@nixpkgs.nixlore.dev>
References: <105438@nixpkgs.nixlore.dev> <105438.rc554527320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105438#discussion_r554547561
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://sile-typesetter.org/";
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;   # https://github.com/NixOS/nixpkgs/issues/23018

The error happens during the checkPhase because it tries to call the `sile` executable, which shebang points to the luaEnv wrapper, hence it refers to that issue.
