From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlcipher: enable JSON1 extension
Date: Thu, 13 Jan 2022 16:39:15 +0000
Message-ID: <154863.rc784132632@nixpkgs.nixlore.dev>
In-Reply-To: <154863.patch.3fc8be277da9@nixpkgs.nixlore.dev>
References: <154863@nixpkgs.nixlore.dev> <154863.patch.3fc8be277da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154863#discussion_r784132632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlcipher/default.nix b/pkgs/development/libraries/sqlcipher/default.nix
> @@ -21,9 +21,24 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DSQLITE_ENABLE_STMT_SCANSTATUS"
> +    "-DSQLITE_ENABLE_UNLOCK_NOTIFY"
> +    "-DSQLITE_SOUNDEX"
> +    "-DSQLITE_SECURE_DELETE"
> +    "-DSQLITE_MAX_VARIABLE_NUMBER=250000"
> +    "-DSQLITE_MAX_EXPR_DEPTH=10000"
> +
> +    # Additional flags for sqlcipher

```suggestion
  CFLAGS = sqlite.CFLAGS ++ [
```
Can we do this?
