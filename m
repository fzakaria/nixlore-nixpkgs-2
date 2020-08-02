From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Sun, 02 Aug 2020 10:19:01 +0000
Message-ID: <94444.c667655384@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-667655384
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr did you test #94532 with your Mesa override?:
```nix
{
  hardware.opengl.package = (pkgs.mesa.override {
    galliumDrivers = [ "radeonsi" "virgl" "swrast" "iris" ];
  }).drivers;
}
```

I just tried to update Mesa on my system and got the segmentation fault with `iris` as well. When I tried to test #94532 it didn't cause any rebuilds and I had to drop my `mesa.override { ... }` so that the workaround in `pkgs/top-level/all-packages.nix` was applied:
```nix
  mesa = callPackage ../development/libraries/mesa {
    llvmPackages = llvmPackages_9;
    inherit (darwin.apple_sdk.frameworks) OpenGL;
    inherit (darwin.apple_sdk.libs) Xplugin;
  }
    # Temporary fix for .drivers that avoids causing lots of rebuilds; see #91145
     // { drivers = (mesa.overrideAttrs (a: {
            nativeBuildInputs = [ patchelf_0_9 ] ++ a.nativeBuildInputs or [];
          })).drivers;
        }
    ;

```

I guess the problem is that using `override` on `mesa` doesn't re-apply the temporary fix for the drivers output (and `drivers` will be updated due to the override).

So on my setup `glxgears` already works with `iris` with only the previous fix (#91145 and without #94532) as long as I don't override Mesa.

@vcunat maybe we should use another approach here (I don't mind, but I'm not sure how many users override Mesa)?
