From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 02 Apr 2021 00:15:01 +0000
Message-ID: <112477.rc606010616@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc605917075@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc605917075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606010616
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,102 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +    rm $out/bin/${pname}.bat # windows file
> +    # contains secrets and should not be in the nix store
> +    # TODO document how to handle RELEASE_COOKIE
> +    # secrets should not be in the nix store.
> +    # This is only used for connecting multiple nodes
> +    rm $out/releases/COOKIE

I think the relevant parts are here
```
# Prepare the wrapper script
    substitute release/language_server.sh $out/bin/elixir-ls \
      --replace 'exec "''${dir}/launch.sh"' "exec $out/lib/launch.sh"
    chmod +x $out/bin/elixir-ls
    # prepare the launcher
    substituteInPlace $out/lib/launch.sh \
      --replace "ERL_LIBS=\"\$SCRIPTPATH:\$ERL_LIBS\"" \
                "ERL_LIBS=$out/lib:\$ERL_LIBS" \
      --replace "exec elixir" "exec ${elixir}/bin/elixir"
```
