From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Sat, 17 Dec 2022 02:34:29 +0000
Message-ID: <178258.rc1051293656@nixpkgs.nixlore.dev>
In-Reply-To: <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.patch.d0745d7b3b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1051293656
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_TOML11=${toml11}"
> +  ];
> +
> +  nativeBuildInputs = [ cmake git cacert ];
> +  buildInputs = [
> +    (if stdenv.isDarwin
> +      then boost179
> +      else (boost179.override { enableShared = false; enableStatic = true; }))

```suggestion
    (boost179.override { 
      enableShared = !stdenv.isDarwin;
      enableStatic = stdenv.isDarwin; 
    })
```
