From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 02:53:29 +0000
Message-ID: <122374.rc630689177@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630611976@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630611976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630689177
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

The reason the symlink doesn't appear is because of the -H flag. I wanted to add the comment to explain why we use the -H flag here.
If you remove it, compilation will fail saying it can't find a file. if you look into the phoenix dependency you will see something like 
```
erlang/lib/phoenix-1.5.8🔒
❯ ls
Permissions Size User Date Modified Name
dr-xr-xr-x     - root  1 Jan  1970  ebin
lrwxr-xr-x    16 root  1 Jan  1970  priv -> ../../../../priv
```
Let me know if anything doesn't make sense.
