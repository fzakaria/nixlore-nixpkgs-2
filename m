From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: use CXX to compile C++, optimize and strip
Date: Fri, 29 Oct 2021 18:00:01 +0000
Message-ID: <143703.rc739435710@nixpkgs.nixlore.dev>
In-Reply-To: <143703.patch.1357565ce0dd@nixpkgs.nixlore.dev>
References: <143703@nixpkgs.nixlore.dev> <143703.patch.1357565ce0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143703#discussion_r739435710
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -29,29 +28,37 @@ stdenv.mkDerivation {
> [...]
>    buildPhase = ''
> +    CFLAGS="-I$src/src -O2"
> +    CXXFLAGS="-I$src/src -O2"
>      runHook preBuild
> -    scanner_cc="$src/src/scanner.cc"
> -    if [ ! -f "$scanner_cc" ]; then
> -      scanner_cc=""
> +    # When both scanner.{c,cc} exist, use the C++ one.

Not against this in any way, but curious why?
