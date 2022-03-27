From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: 0.3 -> unstable-2022-03-22
Date: Sun, 27 Mar 2022 21:01:43 +0000
Message-ID: <165342.rc835961959@nixpkgs.nixlore.dev>
In-Reply-To: <165342.patch.af670b2992b1@nixpkgs.nixlore.dev>
References: <165342@nixpkgs.nixlore.dev> <165342.patch.af670b2992b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165342#discussion_r835961959
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -1,68 +1,87 @@
> [...]
>      EOF
>      chmod +x $out/bin/cosmoc
> +
> +    pushd o
> +    find -iname "*.com" -type f -exec install -D {} $out/{} \;
> +    popd
> +    find -iname "*.h" -type f -exec install -D {} $out/include/{} \;
> +    find -iname "*.inc" -type f -exec install -D {} $out/include/{} \;

```suggestion
    find -iname "*.h" -type f -exec install -m644 -D {} $out/include/{} \;
    find -iname "*.inc" -type f -exec install -m644 -D {} $out/include/{} \;
```
those don't need to be executable
