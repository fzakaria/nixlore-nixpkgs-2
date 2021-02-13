From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Feb 2021 02:43:21 +0000
Message-ID: <112477.rc575608416@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc575231147@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc575231147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r575608416
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,71 @@
> [...]
> -      ${erlang}/bin/escript ${bootstrapper}
> -      runHook postConfigure
> -    ''
> -    else configurePhase ;
> +      postUnpack = ''
> +        export HEX_HOME="$TMPDIR/hex"
> +        export MIX_HOME="$TMPDIR/mix"
> +        export MIX_DEPS_PATH="$TMPDIR/deps"

So regarding this, doing a cp on $src will not work
`cp: cannot create directory '/nix/store/ycqg5a39gzjcvim7cszk7q7260glw7lm-source/deps': Permission denied`
I learned something today as well.

I also tried not copying the dependency folder, but it doesn't work. The compilation of the dependencies will require that the dependency folder is writable. I also learned that today. I added a comment to prevent future people from being tricked.
