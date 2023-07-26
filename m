From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Wed, 26 Jul 2023 02:48:25 +0000
Message-ID: <242666.c1650892631@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1650892631
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However what does that mean for a consumer of those packages? Does that mean that changing the default SDK at the package set level would only apply to certain packages? Hopefully packages using a specific non-default SDK would be the exception, and once we have many SDKs, we can have package specify the minimum SDK version, and then they can use either that, or the default SDK version, if the default SDK version is new enough. That would let consumers override both the host and target platforms to be newer than the current nixpkgs default, and have the packages pick it up.

I’d like to work through the MoltenVK to make sure I understand how this would work (especially since I do now realize I had it backwards regarding host and target). Assume that `requireSdk` sets the `darwinSdkVersion` to at least the requested SDK version but allows higher versions if that is the default.

    { ... }: args elided

    let
      stdenv' = stdenv.override (old: {
        hostPlatform = requireSdk "13.3" old.hostPlatform;
      });
      # or even the following, and it takes care of overriding `hostPlatform`
      # stdenv' = requireSdk "13.3" stdenv;
    in
    stdenv'.mkDerivation (finalAttrs: {
      pname = "MoltenVK";
      version = "1.2.4";

      src = fetchFromGitHub { /* -- 8< -- snip  -- 8< -- */ };
      patches = [ /* -- 8< -- snip  -- 8< -- */ ];

      # These are for the target platform (10.11+).
      depsTargetTarget = [ cereal glslang simd spirv-tools vulkan-headers ];
      depsBuildTarget = [ cctools sigtool ];

      # These are for the host platform (latest SDK).
      buildInputs = [ AppKit, Foundation, MacOSX-SDK, Metal, QuartzCore ];
      nativeBuildInputs = [ xcbuild ];

      env.NIX_CFLAGS_COMPILE = toString [
        "-isystem ${lib.getDev pkgsTargetTarget.libcxx}/include/c++/v1"
        "-I${lib.getDev pkgsTargetTarget.spirv-cross}/include/spirv_cross"
        "-I${lib.getDev pkgsTargetTarget.spirv-headers}/include/spirv/unified1/"
      ];

      outputs = [ "out" "bin" "dev" ];

      dontConfigure = true;

      postPatch = '' # -- 8< -- snip  -- 8< --'';

      buildPhase = '' # -- 8< -- snip  -- 8< --'';

      installPhase = '' # -- 8< -- snip  -- 8< --'';

      # This would execute on the build host against the target target.
      postFixup = ''
        install_name_tool -id "$out/lib/libMoltenVK.dylib" "$out/lib/libMoltenVK.dylib"
        codesign -s - -f "$out/lib/libMoltenVK.dylib"
        codesign -s - -f "$bin/bin/MoltenVKShaderConverter"
      '';

      passthru = { /* -- 8< -- snip  -- 8< -- */ };

      meta = { /* -- 8< -- snip  -- 8< -- */ };
    }

That’s very similar to the status quo today. The 11.0 SDK stdenv sets `targetPlatform` to the selected SDK, but that’s not right. It should be `hostPlatform`. Would the `targetPlatform` then be responsible for setting the deployment target? The generic stdenv currently uses `darwinMinVersion` for the `hostPlatform`.

The other question I have is how those dependencies are determined. Would they be spliced into the derivation? You just use `darwin.apple_sdk`, and depending on where you use it, you get the required versions?
