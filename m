From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosImages: add to pkgs
Date: Fri, 07 Jan 2022 20:16:23 +0000
Message-ID: <153551.rc780505409@nixpkgs.nixlore.dev>
In-Reply-To: <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev> <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551#discussion_r780505409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34201,4 +34202,24 @@ with pkgs;
> [...]
>    zthrottle = callPackage ../tools/misc/zthrottle { };
> +
> +  # Only expose images for mono-platform stdenv's
> +  #
> +  # Conditional logic must use super, as using pkgs will
> +  # cause infinite recursion when trying to determine a fixed point
> +
> +} // lib.optionalAttrs (super.stdenv.isLinux && (super.hostPlatform.system == super.targetPlatform.system)) {

```suggestion
} // lib.optionalAttrs (super.stdenv.isLinux && super.hostPlatform.system == super.targetPlatform.system) {
```
Technically unnecessary, just liked how they read.
