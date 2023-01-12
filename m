From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Thu, 12 Jan 2023 19:41:20 +0000
Message-ID: <208685.rc1068564170@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068281262@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068281262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1068564170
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

No,

> A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.

The `sourceProvenance` specification is sort of a (Edit: unkind characterization).   But it's better than nothing.

I carefully reviewed all the files in the source tarball after filtering out obviously-source extensions like `.c` and `.h`.  It's clean, unlike the `arm-trusted-firmware` which has binaries lurking all over the place.  This attribute makes it clear that somebody has done that, rather then nobody having done it yet (which is the default, and in fact the case for most of nixpkgs).
