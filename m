From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: split manual into separate output
Date: Thu, 25 May 2023 17:45:30 +0000
Message-ID: <224295.rc1205837765@nixpkgs.nixlore.dev>
In-Reply-To: <224295.rc1204912483@nixpkgs.nixlore.dev>
References: <224295@nixpkgs.nixlore.dev> <224295.rc1204912483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224295#discussion_r1205837765
X-GitHub-Login: KAction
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

Technically, if there is something around that referenced in Nix to `${lua}/share/doc/lua/manua.html`, new output already broke it, because now it is `${lua.doc}/share/doc/lua/manua.html`

On other hand, I introduced `doc` output in dozen of packages already, and nobody complained about things like that, fwiw.
