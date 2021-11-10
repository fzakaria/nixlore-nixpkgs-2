From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_pidgin-with-plugins:_fix_evaluation_failure_in_?= =?utf-8?q?use_of_non-existent_'m=E2=80=A6?=
Date: Wed, 10 Nov 2021 18:13:31 +0000
Message-ID: <145321.rc746861120@nixpkgs.nixlore.dev>
In-Reply-To: <145321.rc746418006@nixpkgs.nixlore.dev>
References: <145321@nixpkgs.nixlore.dev> <145321.rc746418006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321#discussion_r746861120
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -94,6 +94,6 @@ let unwrapped = stdenv.mkDerivation rec {
>  
>  in if plugins == [] then unwrapped
>      else import ./wrapper.nix {
> -      inherit makeWrapper symlinkJoin plugins;
> +      inherit lib makeWrapper symlinkJoin plugins;

Sounds good. Added `callPackage`. `inherit` is left for `plugins`.
