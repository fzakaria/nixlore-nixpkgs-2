From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix static build
Date: Mon, 17 Jan 2022 18:36:55 +0000
Message-ID: <154048.rc786232908@nixpkgs.nixlore.dev>
In-Reply-To: <154048.rc785834577@nixpkgs.nixlore.dev>
References: <154048@nixpkgs.nixlore.dev> <154048.rc785834577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154048#discussion_r786232908
X-GitHub-Login: KAction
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

Well, yes. Don't preCheck run on cross builds?
