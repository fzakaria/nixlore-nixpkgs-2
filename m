From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Wed, 14 Jun 2023 21:40:20 +0000
Message-ID: <237151.rc1230198527@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1230198527
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      substituteInPlace "$f" --replace '/usr/bin/env' '${buildPackages.coreutils}/bin/env'
> +    done
> +  ''
> +  # i686 patches from https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755
> +  # The build script unpacks some files so we can't patch ahead of time, instead patch the script
> +  # to patch after it extracts
> +
> +  + lib.optionalString i686Build ''

```suggestion
  + lib.optionalString (targetArchitecture == "i686") ''
```
