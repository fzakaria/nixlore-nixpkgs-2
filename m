From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sun, 03 Oct 2021 02:26:32 +0000
Message-ID: <140317.rc720756715@nixpkgs.nixlore.dev>
In-Reply-To: <140317.rc720740101@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev> <140317.rc720740101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#discussion_r720756715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -100,6 +102,58 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # some tests want to use files under /bin as example files
> +    for f in regress/sftp-cmds.sh regress/forwarding.sh; do
> +      substituteInPlace $f --replace '/bin' "$(dirname $(type -p ls))"
> +    done
> +
> +    # set up NIX_REDIRECTS for direct invocations
> +    set -a; . ~/.ssh/environment.base; set +a

I like to write out . explicitly because you can miss the little dot quite easily.
