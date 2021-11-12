From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernels: set testing to latest if it's newer
Date: Fri, 12 Nov 2021 10:42:41 +0000
Message-ID: <144979.rc748150417@nixpkgs.nixlore.dev>
In-Reply-To: <144979.patch.9aca31519c97@nixpkgs.nixlore.dev>
References: <144979@nixpkgs.nixlore.dev> <144979.patch.9aca31519c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144979#discussion_r748150417
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -181,12 +181,17 @@ in {
> [...]
> +    linux_testing = let
> +      latest = packageAliases.linux_latest.kernel;
> +      testing = callPackage ../os-specific/linux/kernel/linux-testing.nix {
> +        kernelPatches = [
> +          kernelPatches.bridge_stp_helper
> +          kernelPatches.request_key_helper
> +        ];
> +      };

It's a small thing, but could we switch the order of the declarations of `latest` and `testing`? It's a bit confusing to see the definition for `linux_testing` _start_ by getting the latest kernel, rather than starting with the testing kernel.
