From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-archive: init at 0.1.14
Date: Sun, 09 Jul 2023 14:27:12 +0000
Message-ID: <242304.rc1257492457@nixpkgs.nixlore.dev>
In-Reply-To: <242304.patch.2f456dc31c0b@nixpkgs.nixlore.dev>
References: <242304@nixpkgs.nixlore.dev> <242304.patch.2f456dc31c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242304#discussion_r1257492457
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-archive/default.nix b/pkgs/tools/filesystems/fuse-archive/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp out/fuse-archive $out/bin/fuse-archive
> +
> +    runHook postInstall
> +  '';

I was reading the [Makefile](https://github.com/google/fuse-archive/blob/v0.1.14/Makefile) and found a `prefix` variable. Can you try this?

```suggestion
  makeFlags = [
    "prefix=${placeholder "out"}" 
  ];
```
