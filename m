From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Thu, 28 Jul 2022 13:18:32 +0000
Message-ID: <182980.rc932207503@nixpkgs.nixlore.dev>
In-Reply-To: <182980.rc931875939@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev> <182980.rc931875939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980#discussion_r932207503
X-GitHub-Login: pennae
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

added a note. though this does raise the question of whether the JSON and TOML readers shouldn't just propagate context as well?
