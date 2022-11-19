From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 07:37:36 +0000
Message-ID: <198825.rc1027050408@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039255@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027050408
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pytest
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    NIX_HARDENING_ENABLE="" NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -fPIC" \
> +      pytest -k "not test_cli_permissions"

How do you provide the requisite environment variables to pytest then? I've read the hook's source code and it doesn't seem to support this. I could `export` in preCheckPhase but then the environment leaks to everything running later in the derivation unless I also restore in postCheckPhase, and that seems like a lot of effort for very marginal wins.
