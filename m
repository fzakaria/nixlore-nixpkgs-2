From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix static build
Date: Mon, 17 Jan 2022 16:27:19 +0000
Message-ID: <154048.rc786154271@nixpkgs.nixlore.dev>
In-Reply-To: <154048.rc785834577@nixpkgs.nixlore.dev>
References: <154048@nixpkgs.nixlore.dev> <154048.rc785834577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154048#discussion_r786154271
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

I can't tell why, but the code in preCheck is not even run for the static build. If it was, it would fail on the line `cp $HOME/.ssh/environment.base $HOME/.ssh/environment` because that file would not exist. Probably better disable all of preCheck, so not make an impression that any of it is relevant.
