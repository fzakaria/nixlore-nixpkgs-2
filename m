From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Mon, 20 Jan 2025 17:58:37 +0000
Message-ID: <167220.rc1922729689@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc1414744634@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc1414744634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1922729689
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +    ./01-gtmsecshr-relocate.patch
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-DYDB_EXTERNAL_SECSHR_PARENT_DIR=\"${ydbSecRunDir}\"";
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = buildInputs ++ [

OK, it is explicit now. There is a big overlap between runtime and build time deps because YottaDB is a compiler, and it compiles itself and various library code at build time, but also compiles things at runtime during its normal production operation. I can revisit the dependencies, but it is a bit messy to keep the list duplicated.
