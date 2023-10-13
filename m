From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Fri, 13 Oct 2023 07:34:52 +0000
Message-ID: <256934.rc1357876483@nixpkgs.nixlore.dev>
In-Reply-To: <256934.patch.08683fb768b3@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev> <256934.patch.08683fb768b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#discussion_r1357876483
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser/update.nix b/pkgs/applications/networking/browsers/tor-browser/update.nix
> @@ -47,13 +50,13 @@ writeShellScript "update-${pname}" ''
> [...]
> +    ['x86_64-linux']='linux-x86_64'
> +    ['i686-linux']='linux-i686'
>    )
>  
>    for platform in ${lib.escapeShellArgs meta.platforms}; do
>      arch="''${platforms[$platform]}"
> -    sha256=$(cat "$HOME/shasums" | grep "${prefix}""$arch-$version""${suffix}" | cut -d" " -f1)
> +    sha256=$(cat "$HOME/shasums" | grep "${name}-$arch-$version.tar.xz" | cut -d" " -f1)

`cat` seems unnecessary.

```suggestion
    sha256=$(grep "${name}-$arch-$version.tar.xz" "$HOME/shasums" | cut -d" " -f1)
```
