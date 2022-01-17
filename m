From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix static build
Date: Mon, 17 Jan 2022 10:37:13 +0000
Message-ID: <154048.rc785834577@nixpkgs.nixlore.dev>
In-Reply-To: <154048.patch.8a81d0fe5d06@nixpkgs.nixlore.dev>
References: <154048@nixpkgs.nixlore.dev> <154048.patch.8a81d0fe5d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154048#discussion_r785834577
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

Are you disabling this piece only to avoid reference to (presumably broken) `pkgsStatic.libredirect`? I don't understand how the tests pass without enabling the dummy /etc/passwd
