From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 00:26:39 +0000
Message-ID: <122374.rc630626759@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630626759
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +        fd="_build/$MIX_ENV/lib/${name}/$reldir"
> +        [ -d "$fd" ] || continue
> +        cp -Hrt "$out/lib/erlang/lib/${name}-${version}" "$fd"
> +        success=1
> +      done
> +      runHook postInstall
> +    '';
> +

we have to include
```
# stripping does not have any effect on beam files
dontStrip = true;
```
