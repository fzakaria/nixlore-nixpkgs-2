From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stb: add pkgconfig file
Date: Tue, 24 May 2022 10:33:45 +0000
Message-ID: <173412.rc880341028@nixpkgs.nixlore.dev>
In-Reply-To: <173412.patch.fd2ae0765496@nixpkgs.nixlore.dev>
References: <173412@nixpkgs.nixlore.dev> <173412.patch.fd2ae0765496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173412#discussion_r880341028
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stb/default.nix b/pkgs/development/libraries/stb/default.nix
> @@ -14,8 +14,17 @@ stdenv.mkDerivation {
> [...]
> -    mkdir -p $out/include/stb
> +    mkdir -p $out/include/stb $out/lib/pkgconfig
>      cp *.h $out/include/stb/
> +
> +    cat << EOF > $out/lib/pkgconfig/stb.pc
> +    prefix=''${out}
> +    includedir=\''${prefix}/include/stb
> +    Cflags: -I\''${includedir}

The example in this [pkg-config guide](https://people.freedesktop.org/~dbn/pkg-config-guide.html) would have us write:

```
includedir=\''${prefix}/include
Cflags: -I\''${includedir}/stb
```

What do you think?
