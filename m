From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix build on x86_64-darwin
Date: Sat, 08 Jul 2023 06:09:16 +0000
Message-ID: <242108.rc1257070669@nixpkgs.nixlore.dev>
In-Reply-To: <242108.rc1257031976@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev> <242108.rc1257031976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108#discussion_r1257070669
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -244,6 +244,9 @@ let
>      ++ lib.optionals (langD) [
>        "--with-target-system-zlib=yes"
>      ]
> +    ++ lib.optionals (targetPlatform.system == "x86_64-darwin") [

Ideally `gcc` should use the same assembler in `stage2` and `stage3`. Do I understand correctly it uses different ones? That would be very scary.
