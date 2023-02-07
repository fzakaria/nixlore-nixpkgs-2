From: "pr0ton11" <pr0ton11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 07 Feb 2023 09:15:50 +0000
Message-ID: <207552.c1420440939@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1420440939
X-GitHub-Login: pr0ton11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Guys

No matter what I try at the moment I am getting an issue rebuilding my flake:

```
error: builder for '/nix/store/hcj1gisgq0wy52ksw1pgyyb93a2wc4hv-mesa-22.3.4.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency libtizonia found: NO (tried pkgconfig and cmake)
       > Run-time dependency libtizplatform found: NO (tried pkgconfig and cmake)
       > Run-time dependency tizilheaders found: NO (tried pkgconfig and cmake)
       > Run-time dependency libva found: YES 1.17.0
       > Header "va/va.h" has symbol "VASurfaceAttribDRMFormatModifiers" with dependency libva: YES
       > Run-time dependency libclc found: NO (tried pkgconfig)
       >
       > meson.build:945:2: **ERROR: Dependency "libclc" not found, tried pkgconfig**
       >
       > A full log can be found at /build/mesa-22.3.4/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/hcj1gisgq0wy52ksw1pgyyb93a2wc4hv-mesa-22.3.4.drv'.
error: 1 dependencies of derivation '/nix/store/97z3hzz11jadd7148q6l4s13w9wbhfxr-opengl-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gq9nc4iybn1w81nqqy3kd9n37278h4cf-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/islwydymqfgf1gp7isq357q0881lagf7-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4q2ds98haq8rlhxrhwvwqmz9njqqhc4d-etc.drv' failed to build
```

I tried to add libclc to the system packages without any success.

Also I found out that llvmPackages_15 hit unstable, so no need to put staging anymore:
```
  hardware.opengl.package = (pkgs.mesa.override {
    llvmPackages = pkgs.llvmPackages_15;
    enableOpenCL = false;
  }).drivers;
```
