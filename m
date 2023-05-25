From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: split manual into separate output
Date: Thu, 25 May 2023 01:50:28 +0000
Message-ID: <224295.rc1204912483@nixpkgs.nixlore.dev>
In-Reply-To: <224295.patch.496a143d8470@nixpkgs.nixlore.dev>
References: <224295@nixpkgs.nixlore.dev> <224295.patch.496a143d8470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224295#discussion_r1204912483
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

Should this be linked to lua/ and lua-version/ like the pkgconfig files above?

Substitution looks like it should be ${version} not $version, did you test if the outputs ended up in the right place?
