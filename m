From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Fri, 06 Jan 2023 14:13:19 +0000
Message-ID: <93436.rc1063466171@nixpkgs.nixlore.dev>
In-Reply-To: <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.patch.526557d31b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1063466171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    for f in $out/opt/Vivado/$version/bin/unwrapped/lnx64.o/*
> +    do
> +        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f || true
> +    done
> +    for f in $out/opt/SDK/$version/bin/unwrapped/lnx64.o/*
> +    do
> +        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f || true
> +    done

```suggestion
    # Patch ELFs
    for f in $out/opt/Vivado/$version/bin/unwrapped/lnx64.o/*; do
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f
    done
    for f in $out/opt/SDK/$version/bin/unwrapped/lnx64.o/*; do
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f
    done
```
the build should fail if patchelf fails
