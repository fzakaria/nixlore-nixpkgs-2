From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Tue, 03 Aug 2021 11:20:19 +0000
Message-ID: <98214.rc681666645@nixpkgs.nixlore.dev>
In-Reply-To: <98214.patch.33355cc5be73@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev> <98214.patch.33355cc5be73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#discussion_r681666645
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -77,7 +80,12 @@ let
> [...]
>            runHook postInstall
>          '';
> +
>          meta = if meta.broken or false then meta // { hydraPlatforms = lib.platforms.none; } else meta;
> +
> +        # Retrieve all packages from the finished package set that have the current package as a dependency and build them
> +        passthru.tests = with builtins;
> +          lib.filterAttrs (name: pkg: agdaPackages.lib.isUnbrokenAgdaPackage pkg && elem pname (map (pkg: pkg.pname) pkg.buildInputs)) agdaPackages;

```suggestion
          lib.filterAttrs (name: pkg: self.lib.isUnbrokenAgdaPackage pkg && elem pname (map (pkg: pkg.pname) pkg.buildInputs)) self;
```

@alexarice Is that your suggestion?
