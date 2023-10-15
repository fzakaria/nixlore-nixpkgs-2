From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Sun, 15 Oct 2023 09:47:30 +0000
Message-ID: <256516.rc1359844335@nixpkgs.nixlore.dev>
In-Reply-To: <256516.rc1358920137@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev> <256516.rc1358920137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#discussion_r1359844335
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -585,7 +585,7 @@ lib.composeManyExtensions [
>  
>        duckdb = super.duckdb.overridePythonAttrs (old: {
>          postPatch = lib.optionalString (!(old.src.isWheel or false)) ''
> -          cd tools/pythonpkg
> +          ${lib.optionalString (lib.versionOlder old.version "0.8") "cd tools/pythonpkg"}

Well, yes, but the super derivation here is the poetry2nix version of the duckdb python lib. This change aligns the override with the one in the poetry2nix repo.
