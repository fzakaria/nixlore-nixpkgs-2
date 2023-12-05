From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Tue, 05 Dec 2023 01:48:34 +0000
Message-ID: <167220.rc1414744634@nixpkgs.nixlore.dev>
In-Reply-To: <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.patch.3c51f6449706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1414744634
X-GitHub-Login: AndersonTorres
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

```suggestion
  nativeBuildInputs = [
```

1. Be explicit.
2. Why??
