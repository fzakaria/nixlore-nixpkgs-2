From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Tue, 01 Mar 2022 20:27:38 +0000
Message-ID: <150898.rc817115779@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r817115779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,99 @@
> [...]
> +args:
> +let
> +  pkgs = import ${PWD%/*/*/*} args;
> +in
> +  pkgs // { lsquic = pkgs.callPackage $PWD/lsquic.nix {}; }
> +eof
> +
> +    lsquic_old_version=$(nix-instantiate --eval --strict --json -A lsquic.version --expr "import $tmp {}" | jq -r)

Is this done like this because `lsquic` is not exported from `pkgs.*`? If so, I suggest setting `passthru.lsquic` in the invidious derivation, so that you don't have to hack around this and can use `pkgs.invidious.lsquic.version` instead.
