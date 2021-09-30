From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 110 -> 115+unstable=2021-08-18
Date: Thu, 30 Sep 2021 14:58:38 +0000
Message-ID: <140043.rc719495279@nixpkgs.nixlore.dev>
In-Reply-To: <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
References: <140043@nixpkgs.nixlore.dev> <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140043#discussion_r719495279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/higan/default.nix b/pkgs/misc/emulators/higan/default.nix
> @@ -1,135 +1,158 @@
> [...]
>    };
> 
> -  patches = [ ./0001-change-flags.diff ];
> -  postPatch = ''
> -    sed '1i#include <cmath>' -i higan/fc/ppu/ppu.cpp
> +  nativeBuildInputs = [
> +    pkg-config
> +  ] ++ optionals stdenv.isDarwin [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
