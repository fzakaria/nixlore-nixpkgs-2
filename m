From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.35.2 -> 3.35.5
Date: Sun, 30 May 2021 18:03:51 +0000
Message-ID: <124242.rc642109270@nixpkgs.nixlore.dev>
In-Reply-To: <124242.patch.3c1bcd240bb4@nixpkgs.nixlore.dev>
References: <124242@nixpkgs.nixlore.dev> <124242.patch.3c1bcd240bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124242#discussion_r642109270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -12,19 +12,23 @@ in
> [...]
>    };
>  
>    outputs = [ "bin" "dev" "out" ];
>    separateDebugInfo = stdenv.isLinux;
>  
>    buildInputs = [ zlib ] ++ optionals interactive [ readline ncurses ];
>  
> +  preConfigure = lib.optionalString (stdenv.isAarch64) ''

```suggestion
  # required for aarch64 but applied for all arches for simplicity
  preConfigure = ''
```
