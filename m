From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Mon, 22 Jun 2020 17:34:45 +0000
Message-ID: <90706.rc443720047@nixpkgs.nixlore.dev>
In-Reply-To: <90706.rc441975661@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.rc441975661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r443720047
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  patches = [
> +    ./prometheus-client-c-0.1.1.patch
> +  ];
> +
> +  preConfigure = ''
> +    cd prom
> +    export TEST=0

If you don't have `TEST` set at all, building fails (checked locally when I made my earlier comment).


```
CMake Error at CMakeLists.txt:124 (if):
  if given arguments:

    "EQUAL" "1"

  Unknown arguments specified
```
