From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 13 Jan 2023 12:57:15 +0000
Message-ID: <208685.rc1069411176@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068281262@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068281262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1069411176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +      with lib.systems.inspect.patterns;
> +      lib.optionals (!enableUnstable && lib.versionOlder finalAttrs.version "1.4.1") [
> +        isAarch64
> +        isPower64
> +      ];
> +    */
> +
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

> > A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.

Either I misunderstand this but to me it means that if sourceProvenance is unset it defaults to fromSource.
