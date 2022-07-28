From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Thu, 28 Jul 2022 07:32:25 +0000
Message-ID: <182980.rc931875939@nixpkgs.nixlore.dev>
In-Reply-To: <182980.patch.a02e3f28aa19@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev> <182980.patch.a02e3f28aa19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980#discussion_r931875939
X-GitHub-Login: alyssais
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

I think any time we use `builtins.unsafe*`, that at least warrants a comment explaining why that use is safe.
