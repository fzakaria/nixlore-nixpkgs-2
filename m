From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Fri, 13 Jan 2023 12:15:29 +0000
Message-ID: <176140.rc1069355138@nixpkgs.nixlore.dev>
In-Reply-To: <176140.rc1069232566@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.rc1069232566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r1069355138
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m755 VVVVVV $out/bin/${pname}
> +
> +    mkdir -p $out/share/pixmaps
> +    install -D -m644 "$src/desktop_version/icon.ico" "$out/share/pixmaps/VVVVVV.png"

```
-d, --directory
       treat all arguments as directory names; create all components of the spec‐
       ified directories
```
```
bt1cn@NixTop:/dev/shm
↪ touch test

bt1cn@NixTop:/dev/shm
↪ install -dD -m644 ./test ./examples/test2
install: cannot create directory './test': File exists
```
```suggestion
    install -Dm644 "$src/desktop_version/icon.ico" "$out/share/pixmaps/VVVVVV.png"
```
