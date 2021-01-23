From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: Add more symlinks to lua.pc
Date: Sat, 23 Jan 2021 20:11:17 +0000
Message-ID: <110616.rc563193963@nixpkgs.nixlore.dev>
In-Reply-To: <110616.patch.67517466716a@nixpkgs.nixlore.dev>
References: <110616@nixpkgs.nixlore.dev> <110616.patch.67517466716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110616#discussion_r563193963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -83,7 +83,9 @@ self = stdenv.mkDerivation rec {
>      Libs: -L$out/lib -llua -lm
>      Cflags: -I$out/include
>      EOF
> +    ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua-${luaversion}.pc"
>      ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${luaversion}.pc"
> +    ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${stdenv.lib.replaceStrings [ "." ] [ "" ] luaversion}.pc"

```suggestion
    ln -s "$out/lib/pkgconfig/lua.pc" "$out/lib/pkgconfig/lua${lib.replaceStrings [ "." ] [ "" ] luaversion}.pc"
```
