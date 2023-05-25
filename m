From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: split manual into separate output
Date: Thu, 25 May 2023 12:55:13 +0000
Message-ID: <224295.rc1205477844@nixpkgs.nixlore.dev>
In-Reply-To: <224295.rc1204912483@nixpkgs.nixlore.dev>
References: <224295@nixpkgs.nixlore.dev> <224295.rc1204912483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224295#discussion_r1205477844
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

```
>> tree (nix-build -A lua.doc)
/nix/store/8601q2nw98m9wa3m8wzjbvw7dkandk5f-lua-5.2.4-doc
└── share
    └── doc
        └── lua-5.2.4
            ├── contents.html
            ├── logo.gif
            ├── lua.css
            ├── manual.css
            ├── manual.html
            ├── osi-certified-72x60.png
            └── readme.html

3 directories, 7 files

```
