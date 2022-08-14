From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: package pool and c variants
Date: Sun, 14 Aug 2022 16:23:41 +0000
Message-ID: <186632.rc945312791@nixpkgs.nixlore.dev>
In-Reply-To: <186632@nixpkgs.nixlore.dev>
References: <186632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186632#discussion_r945312791
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/c.nix b/pkgs/development/python-modules/psycopg/c.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "psycopg-c";
> +  inherit (psycopg) version;
> +  format = "pyproject";
> +
> +  inherit (psycopg) src;

Worth also inheriting any `patches` psycopg has? Best to avoid using a mismatch of source and would be good to get any security patches we hurriedly add, forgetting about the existence of these leaf packages.
