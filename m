From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 19:34:48 +0000
Message-ID: <189495.rc967694576@nixpkgs.nixlore.dev>
In-Reply-To: <189495.rc967683003@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev> <189495.rc967683003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#discussion_r967694576
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
> @@ -0,0 +1,59 @@
> [...]
> +    sha256 = "sha256-hddW/cozboGw693q4k5f4+x9ccQFWFytXPUaBVkFnL4=";
> +  };
> +
> +  configureFlags = [
> +    "--with-system-editline"
> +  ] ++ (lib.optional superServer "--enable-superserver");
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ icu ];

When commented errors as:
Firebird 3: https://termbin.com/lv2o
Firebird 4: https://termbin.com/t4u2
