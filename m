From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 01:24:24 +0000
Message-ID: <108055.rc633966444@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r633966444
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --replace "@GIT_VERSION@" "v${version}" \
> +      --replace "@GIT_DATE@" "2020-12-26" \
> +      --replace "@GIT_BRANCH@" "master" \
> +      --replace "@GIT_TAG@" "v${version}" \
> +      --replace "@GIT_HASH@" "builtfromreleasetarball"
> +  '';
> +
> +  installPhase = ''

Please add `runHook preInstall` at the beginning, and `runHook postInstall` at the end. Otherwise, people who override this package and attempt to use `preInstall` or `postInstall` phases might be confused when nothing happens.
