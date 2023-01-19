From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmon: unbreak on aarch64-darwin
Date: Thu, 19 Jan 2023 07:44:44 +0000
Message-ID: <209793.rc1080902739@nixpkgs.nixlore.dev>
In-Reply-To: <209793.rc1064337314@nixpkgs.nixlore.dev>
References: <209793@nixpkgs.nixlore.dev> <209793.rc1064337314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209793#discussion_r1080902739
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bmon/default.nix b/pkgs/tools/misc/bmon/default.nix
> @@ -12,6 +12,16 @@ stdenv.mkDerivation rec {
> [...]
> +  # https://github.com/Homebrew/homebrew-core/blob/master/Formula/bmon.rb
> +  postPatch = ''
> +    substituteInPlace include/bmon/bmon.h \
> +      --replace "#define __unused__" ""
> +    substituteInPlace src/in_proc.c \
> +      --replace "__unused__" ""
> +    substituteInPlace src/out_curses.c \
> +      --replace "__unused__" ""

Looking at the issue/patch again, why don't you submit this upstream?
