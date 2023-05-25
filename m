From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: split manual into separate output
Date: Thu, 25 May 2023 16:58:27 +0000
Message-ID: <224295.rc1205794903@nixpkgs.nixlore.dev>
In-Reply-To: <224295.rc1204912483@nixpkgs.nixlore.dev>
References: <224295@nixpkgs.nixlore.dev> <224295.rc1204912483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224295#discussion_r1205794903
X-GitHub-Login: LunNova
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

Linking to both is desirable if anything already depends on it existing at the lua/ path.

I'm not sure how to check if anything does.
