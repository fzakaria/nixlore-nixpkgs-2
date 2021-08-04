From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 17:13:18 +0000
Message-ID: <132617.rc682807824@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682807824
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -27,21 +28,33 @@ derivation ({
> [...]
> +  # binaries). By writing this to $out, Nix can find and register
> +  # them as runtime dependencies (since Nix greps for store paths
> +  # through $out to find them)
> +  # https://github.com/NixOS/nixpkgs/pull/95536/files#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160R358
> +  #
> +  # For purity you generally don't want to rely on /bin/sh but since this derivation is *strictly* for a nix-shell
> +  # we can rely on the fact that the underlying system is POSIX compliant.
> +  # This now drops the transitive closure to effectively nothing!

```suggestion
```

This described the PR, not `mkShellMinimal`.
