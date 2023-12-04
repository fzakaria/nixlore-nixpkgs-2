From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Mon, 04 Dec 2023 01:24:26 +0000
Message-ID: <245379.rc1413281157@nixpkgs.nixlore.dev>
In-Reply-To: <245379.rc1413182641@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.rc1413182641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1413281157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -1,8 +1,20 @@
> [...]
>  qtModule {
>    pname = "qttools";
>    propagatedBuildInputs = [ qtbase qtdeclarative ];
> +  buildInputs = lib.optionals withClang [
> +    llvmPackages.libclang
> +    llvmPackages.libllvm
> +  ];
>    outputs = [ "out" "dev" "bin" ];

> Why not do that in a separate PR, across all of the Qt5 modules at once, where you wouldn't have to deal with it having to go through staging?

That's way more work and will take way more time and will probably discover other issues. If we just pretend we didn't look at all the other construction sites and just fix this one, we can feel good about ourselves making one little piece of the code a bit better without starting the big work.
