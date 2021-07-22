From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages: Don't build broken packages on hydra
Date: Thu, 22 Jul 2021 14:47:18 +0000
Message-ID: <131089.rc674872571@nixpkgs.nixlore.dev>
In-Reply-To: <131089.rc674858668@nixpkgs.nixlore.dev>
References: <131089@nixpkgs.nixlore.dev> <131089.rc674858668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131089#discussion_r674872571
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -76,7 +77,7 @@ let
>            find -not \( -path ${everythingFile} -or -path ${lib.interfaceFile everythingFile} \) -and \( ${concatMapStringsSep " -or " (p: "-name '*.${p}'") (extensions ++ extraExtensions)} \) -exec cp -p --parents -t "$out" {} +
>            runHook postInstall
>          '';
> -      };
> +      } // (if broken then { hydraPlatforms = lib.platforms.none; } else {});

Better?
