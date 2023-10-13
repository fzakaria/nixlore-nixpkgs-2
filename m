From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Fri, 13 Oct 2023 22:39:10 +0000
Message-ID: <256516.rc1358920137@nixpkgs.nixlore.dev>
In-Reply-To: <256516.patch.30bdb5579092@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev> <256516.patch.30bdb5579092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#discussion_r1358920137
X-GitHub-Login: ghost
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

I am confused by this postPatch. harlequin uses duckdb 0.8.1 and that derivation should already have postPatch set, however, when i delete this block the postPatch attribute is empty, as is the patches attribute. i wonder how it is getting cleared from the super derivation.
