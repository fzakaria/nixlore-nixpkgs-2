From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Mon, 13 Sep 2021 11:54:18 +0000
Message-ID: <126289.rc707261996@nixpkgs.nixlore.dev>
In-Reply-To: <126289.rc706835286@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.rc706835286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r707261996
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -5,23 +5,93 @@ let
> [...]
> +    options.group = lib.mkOption
> +      { type = lib.types.str;
> +        default = "root";
> +        description = "The group of the wrapper program.";
> +      };
> +    options.permissions = lib.mkOption
> +      { type = fileModeType;
> +        default  = "u+rx,g+x,o+x";

I had to revert this. Apparently it undoes the other changes in
```
chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"    }s,${permissions}"
```
Anyway, the script does a `chmod 0000` before, so it shouldn't be a problem.
