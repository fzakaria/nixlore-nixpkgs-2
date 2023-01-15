From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Sun, 15 Jan 2023 23:26:53 +0000
Message-ID: <208685.rc1070712502@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068281262@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068281262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1070712502
X-GitHub-Login: ghost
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

In the interest of wrapping this up I'll remove it; I'm just kinda miffed that there is no way to indicate that I carefully audited the provenance of the build.
