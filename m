From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix static build
Date: Mon, 17 Jan 2022 18:15:58 +0000
Message-ID: <154048.rc786224123@nixpkgs.nixlore.dev>
In-Reply-To: <154048.rc785834577@nixpkgs.nixlore.dev>
References: <154048@nixpkgs.nixlore.dev> <154048.rc785834577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154048#discussion_r786224123
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -118,19 +116,21 @@ stdenv.mkDerivation rec {
>      cat > $DUMMY_PASSWD <<EOF
>      $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
>      EOF
> -
> +    '' + lib.optionalString (!stdenv.hostPlatform.isStatic) ''

Oh, `pkgsStatic` is counted as a cross build:
https://github.com/NixOS/nixpkgs/blob/4818f809a92b2ef8d8c002c10a29f1080106ee81/pkgs/stdenv/generic/make-derivation.nix#L103
