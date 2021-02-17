From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Wed, 17 Feb 2021 00:49:19 +0000
Message-ID: <113307.rc577242544@nixpkgs.nixlore.dev>
In-Reply-To: <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev> <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#discussion_r577242544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +    libdir="$out/lib/"
> +    mkdir -p $libdir
> +
> +    cp -r ./* $out/ && rm -R ./*
> +
> +    # The snap package has the `ffmpeg.so` file which is copied over with other .so files
> +    mv $out/*.so $libdir

```suggestion
    mkdir -p $out/lib/

    cp -r ./* $out/
    rm -R ./*

    # The snap package has the `ffmpeg.so` file which is copied over with other .so files
    mv $out/*.so $out/lib/
```
