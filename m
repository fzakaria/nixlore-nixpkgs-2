From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Thu, 28 Jul 2022 14:57:40 +0000
Message-ID: <182980.rc932340896@nixpkgs.nixlore.dev>
In-Reply-To: <182980.rc931875939@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev> <182980.rc931875939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980#discussion_r932340896
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -33,7 +33,7 @@ let
>      then builtins.readFile lockFile
>      else args.lockFileContents;
>  
> -  packages = (builtins.fromTOML lockFileContents).package;
> +  packages = (builtins.fromTOML (builtins.unsafeDiscardStringContext lockFileContents)).package;

it cannot propagate context if the resulting value does not contain a string, eg `fromJSON ''{ "some_hash": 2 }''`
But I wonder if builtins.readFile should only carry the context of the content of the file, not of the full store path.
