From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.lldb: deduplicate >10
Date: Sun, 07 May 2023 14:46:29 +0000
Message-ID: <230387.rc1186866104@nixpkgs.nixlore.dev>
In-Reply-To: <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
References: <230387@nixpkgs.nixlore.dev> <230387.patch.d53d5a8b38f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230387#discussion_r1186866104
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -183,11 +183,41 @@ in let
> [...]
> +        #
> +        # See here for some context:
> +        # https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272129132
> +        ++ lib.optional (
> +          stdenv.targetPlatform.isDarwin
> +            && !stdenv.targetPlatform.isAarch64
> +            && (lib.versionOlder darwin.apple_sdk.sdk.version "11.0")
> +        ) ./lldb/cpu_subtype_arm64e_replacement.patch;

What about `bsm-audit-session-header`?
