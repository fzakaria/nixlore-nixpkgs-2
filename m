From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: init at 0.0.0+unstable=2021-09-26
Date: Thu, 30 Sep 2021 15:23:09 +0000
Message-ID: <139573.rc719517733@nixpkgs.nixlore.dev>
In-Reply-To: <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
References: <139573@nixpkgs.nixlore.dev> <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139573#discussion_r719517733
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/001-remove-vendoring.diff b/pkgs/development/interpreters/bqn/cbqn/001-remove-vendoring.diff
> @@ -0,0 +1,15 @@
> [...]
> +@@ -109,9 +109,7 @@ ${bd}/%.o: src/builtins/%.c
> + 
> + 
> + src/gen/customRuntime:
> +-	@echo "Copying precompiled bytecode from the bytecode branch"
> +-	git checkout remotes/origin/bytecode src/gen/{compiler,formatter,runtime0,runtime1,src}
> +-	git reset src/gen/{compiler,formatter,runtime0,runtime1,src}
> ++	echo "src/gen/ files retrieved externally"

Probably should be `@echo` to prevent the command itself from being printed out
