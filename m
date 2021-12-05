From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Sun, 05 Dec 2021 23:18:02 +0000
Message-ID: <148774.rc762631228@nixpkgs.nixlore.dev>
In-Reply-To: <148774.r823447061@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev> <148774.r823447061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#discussion_r762631228
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kaitai_struct/default.nix b/pkgs/development/compilers/kaitai_struct/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp -R $src/lib $out/lib
> +    wrapProgram $out/bin/ksc --prefix PATH : ${lib.makeBinPath [ openjdk8 ] }
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kaitai-io/kaitai_struct_compiler";
> +    description =
> +      "Kaitai Struct: declarative language to generate binary data parsers in C++ / C# / Go / Java / JavaScript / Lua / Perl / PHP / Python / Ruby ";

According to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/030ff68d47fb8595b46f56f58955a55fe663303f/CONTRIBUTING.md?plain=1#L35) the description should not start with the package name

Should also probably mention that it's just the compiler (?)
