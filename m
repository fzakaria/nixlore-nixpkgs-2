From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:51:15 +0000
Message-ID: <91674.rc553338407@nixpkgs.nixlore.dev>
In-Reply-To: <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553338407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -1,30 +1,118 @@
> [...]
> +  doCheck = true;
> +  checkInputs = [ cxxtest ];
> +
> +  # When building with zest GUI, patch plugins
> +  # and standalone executable to properly locate zest
> +  postFixup = lib.optional (guiModule == "zest") ''
> +    rp=$(patchelf --print-rpath "$out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so")
> +    patchelf --set-rpath "${mruby-zest}:$rp" "$out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so"

```suggestion
    patchelf --set-rpath "${mruby-zest}:$(patchelf --print-rpath "$out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so")" \
      "$out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so"
```
