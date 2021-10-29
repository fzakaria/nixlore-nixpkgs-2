From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: use CXX to compile C++, optimize and strip
Date: Fri, 29 Oct 2021 17:59:40 +0000
Message-ID: <143703.rc739435492@nixpkgs.nixlore.dev>
In-Reply-To: <143703.patch.1357565ce0dd@nixpkgs.nixlore.dev>
References: <143703@nixpkgs.nixlore.dev> <143703.patch.1357565ce0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143703#discussion_r739435492
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -29,29 +28,37 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = [ tree-sitter ];
>  
>    dontUnpack = true;
>    dontConfigure = true;
>  
>    buildPhase = ''
> +    CFLAGS="-I$src/src -O2"
> +    CXXFLAGS="-I$src/src -O2"

Why don't you set these in the derivation itself? (I.e. as nix attrs)
