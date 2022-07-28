From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 21:02:12 +0000
Message-ID: <180732.rc932667419@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932587944@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932587944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932667419
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,229 @@
> [...]
> -    runHook preConfigure
> +  preConfigure = ''
> +    # Set build environment
> +    export SONIC_PI_HOME="$TMPDIR/spi"
> +
> +    export HEX_HOME="$TEMPDIR/hex"
> +    export HEX_OFFLINE=1
> +    export MIX_REBAR3="$(type -p rebar3)"

Correct, leaving it in is mostly for semantics. But I can remove it from `nativeBuildInputs` too then
(edit: I've made the change locally and will push it with whatever other changes are needed in regards to the other open review items)
