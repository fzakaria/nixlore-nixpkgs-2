From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 20:45:29 +0000
Message-ID: <180732.rc932654802@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932587944@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932587944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932654802
X-GitHub-Login: winterqt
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

I *think* adding it to `nativeBuildInputs` is redundant, since `nativeBuildInputs` wouldn't affect getting it from the attribute directly as you now do.
