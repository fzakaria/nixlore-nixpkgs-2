From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: split manual into separate output
Date: Wed, 31 May 2023 14:35:09 +0000
Message-ID: <224295.rc1211823928@nixpkgs.nixlore.dev>
In-Reply-To: <224295.patch.496a143d8470@nixpkgs.nixlore.dev>
References: <224295@nixpkgs.nixlore.dev> <224295.patch.496a143d8470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224295#discussion_r1211823928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -132,6 +133,9 @@ stdenv.mkDerivation rec {
>      ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua-${luaversion}.pc"
>      ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${luaversion}.pc"
>      ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${lib.replaceStrings [ "." ] [ "" ] luaversion}.pc"
> +
> +    # Make documentation outputs of different versions co-installable.
> +    mv $out/share/doc/lua $out/share/doc/lua-$version

```suggestion
    mv $out/share/doc/lua $out/share/doc/lua-${version}
```
