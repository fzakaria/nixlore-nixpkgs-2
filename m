From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: 2.0.2 -> 2.1
Date: Sat, 11 Sep 2021 17:55:21 +0000
Message-ID: <135688.rc706641563@nixpkgs.nixlore.dev>
In-Reply-To: <135688.rc706617145@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev> <135688.rc706617145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688#discussion_r706641563
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -1,40 +1,43 @@
> [...]
>  
>  
>  let
>    toolsPath = lib.makeBinPath [ mcpp ];
> +  # The build system of Soufflé 2.1 requires git on the $PATH, but will without
> +  # it as long as it exists with a non-zero code. This should be unnecessary in
> +  # the next release, see SOUFFLE_GIT in CMakeLists.txt.
> +  git = writeShellScript "git" "exit 1";

Sure, happy to. Why is patching preferred, out of curiosity?
