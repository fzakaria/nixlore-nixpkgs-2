From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: init at 0.64.0
Date: Wed, 22 Mar 2023 16:36:57 +0000
Message-ID: <222395.rc1145119066@nixpkgs.nixlore.dev>
In-Reply-To: <222395.rc1145028599@nixpkgs.nixlore.dev>
References: <222395@nixpkgs.nixlore.dev> <222395.rc1145028599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222395#discussion_r1145119066
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vhdl-ls/default.nix b/pkgs/development/tools/language-servers/vhdl-ls/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  ''
> +  # Also make it look up vhdl_libraries in an expected location
> +  + ''

The concatenation's purpose is to remove comments from shell codes, such that changing comments doesn't trigger rebuilds.
