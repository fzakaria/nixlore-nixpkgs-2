From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 15:50:49 +0000
Message-ID: <257452.rc1342153803@nixpkgs.nixlore.dev>
In-Reply-To: <257452.patch.fef9a2a11b64@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev> <257452.patch.fef9a2a11b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#discussion_r1342153803
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -53,8 +62,14 @@ buildPythonPackage rec {
>  
>    preCheck = ''
>      export HOME="$(mktemp -d)"
> +    # duckdb directory prevents loading the python module
> +    mv duckdb duckdb.pk

can probably get rid of these two lines. the `--inplace` added to `setupPyBuildFlags` may be the proper fix for this.
