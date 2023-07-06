From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 3.1.0 -> 3.1.1
Date: Thu, 06 Jul 2023 14:59:07 +0000
Message-ID: <241100.rc1254566755@nixpkgs.nixlore.dev>
In-Reply-To: <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
References: <241100@nixpkgs.nixlore.dev> <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241100#discussion_r1254566755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +      version = finalAttrs.version;
> +    };
> +    checkCoreUtils = self: runCommand "${finalAttrs.pname}-ls-test" {
> +      nativeBuildInputs = [ self coreutils dieHook ];
> +    } ''
> +      ${self}/bin/libtree ${coreutils}/bin/ls > $out || die "libtree failed to show dependencies."
> +      [ -s $out ]
> +    '';

`passthru.tests` should contain derivations. Also `coreutils` in `nativeBuildInputs` are redundant and if we add the package to `PATH`, we can just use it as such:

```suggestion
    checkCoreUtils = runCommand "${finalAttrs.pname}-ls-test" {
      nativeBuildInputs = [
        finalAttrs.finalPackage
        dieHook
      ];
    } ''
      libtree ${coreutils}/bin/ls > $out || die "libtree failed to show dependencies."
      [ -s $out ]
    '';
```
