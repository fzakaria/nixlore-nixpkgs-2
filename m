From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 17:09:54 +0000
Message-ID: <154046.rc789848603@nixpkgs.nixlore.dev>
In-Reply-To: <154046.rc789644389@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.rc789644389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r789848603
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/cabal-paths.patch b/pkgs/development/compilers/ghc/cabal-paths.patch
> @@ -0,0 +1,99 @@
> [...]
> ++              "\n" ++ fnName ++ " = " ++ mkGetEnvOr varName ("return " ++ varName)++"\n"
> ++            else ""
> ++
> ++       absBody = intercalate "\n" $ nixEmitPathFn <$> dirs
> ++
> ++       warnPragma = case filter (not . shouldEmitPath . fst) dirs of
> ++         [] -> ""
> ++	 omittedDirs -> "{-# WARNING \"The functions: "++omittedFns++" Have been omitted by the Nix build system.\" #-}"

Oops, silly Emacs mixing tabs and spaces.  Should now be fixed.
