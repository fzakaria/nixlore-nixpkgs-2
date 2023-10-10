From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 10 Oct 2023 19:41:25 +0000
Message-ID: <251527.rc1353242673@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1352805161@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1352805161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1353242673
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -39,36 +38,37 @@ in
> [...]
> +  nativeCheckInputs = [ binaryen ];
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ llvm clang.cc ]
>      ++ lib.optionals stdenv.isDarwin [ zlib ncurses libffi libxml2 xar ];
>  
> -  doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform);
> +  # can't get tests to run on darwin: fatal error: 'fcntl.h' file not found
> +  doCheck = (stdenv.buildPlatform.canExecute stdenv.hostPlatform) && stdenv.isLinux;

added patch
