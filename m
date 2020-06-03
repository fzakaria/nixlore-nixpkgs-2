From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracy: init at 0.6.3
Date: Wed, 03 Jun 2020 07:01:33 +0000
Message-ID: <89292.rc434349278@nixpkgs.nixlore.dev>
In-Reply-To: <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
References: <89292@nixpkgs.nixlore.dev> <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89292#discussion_r434349278
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    make -C profiler/build/unix/ CFLAGS="$CFLAGS" release
> +    make -C import-chrome/build/unix/ CFLAGS="$CFLAGS" release
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./profiler/build/unix/Tracy-release $out/bin/Tracy
> +    cp ./import-chrome/build/unix/import-chrome-release $out/bin/import-chrome

```suggestion
    install -D ./profiler/build/unix/Tracy-release $out/bin/Tracy
    install -D ./import-chrome/build/unix/import-chrome-release $out/bin/import-chrome
```
