From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 23:52:23 +0000
Message-ID: <122374.rc630611976@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630611976
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    installPhase = attrs.installPhase or ''
> +      runHook preInstall
> +      if [ -d "_build/shared" ]; then
> +        MIX_ENV=shared
> +      fi
> +      mkdir -p "$out/lib/erlang/lib/${name}-${version}"
> +      for reldir in src ebin priv include; do

how about changing this to 
```
# the decision to choose /lib/erlang/lib as the out path is an arbitrary one by the nixpkgs beam maintainers
# there needs to be a uniformisation with the rebar3 output directory
mkdir -p "$out/lib/erlang/lib/${name}-${version}"

# some dependencies like db_connection will build into `shared`
for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do
   
   if test -d $reldir ; then
      # some dependencies will have symlinks, like phoenix priv directory
      cp  -Hrt "$out/lib/erlang/lib/${name}-${version}" "$reldir"
   fi
done
```

so that we could remove the shared stuff above.
