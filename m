From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 12:08:13 +0000
Message-ID: <241741.rc1257249333@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1257249333
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      zig build -Drelease-safe -Dcpu=baseline $zigBuildFlags --prefix $out install
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      inherit (zig.meta) platforms;
> +    } // meta;
> +  }

This function has the shape of an overlay, if you bring `finalAttrs` into scope.
 - this will be helpful if you have to need the overlay to be aware of the final attrs (at some point)
 - you can document it as such

Specifically you can then say:

`buildZigPackage` invokes `mkDerivation` with your package definition and then overlays it, to add its defaults.
Hence the layers are applied in the following order:
1. your argument to `buildZigPackage`
2. zig defaults
3. anything changed afterwards with `overrideAttrs`
4. `mkDerivation` logic, such as the addition of `finalAttrs.finalPackage`
