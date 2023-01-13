From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 13 Jan 2023 13:48:20 +0000
Message-ID: <208685.rc1069480814@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068281262@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068281262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1069480814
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

It is definitely confusing.

But if `sourceProvenance` being missing means the same as `sourceProvenance = [ lib.sourceTypes.fromSource ];`, why does `lib.sourceTypes.fromSource` exist?

Could all occurrences of `fromSource` in nixpkgs be deleted without changing the meaning of anything?  If so, shouldn't we do that?
