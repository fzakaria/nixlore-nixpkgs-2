From: "ccalhoun1999" <ccalhoun1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Mon, 17 Nov 2025 10:36:20 +0000
Message-ID: <124963.c3541056821@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-3541056821
X-GitHub-Login: ccalhoun1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build the engine from source using a fhsenv
```
  base = pkgs-unstable.appimageTools.defaultFhsEnvArgs;
  fhs = pkgs-unstable.buildFHSEnv (
    base
    // {
      name = "fhs";
      targetPkgs =
        pkgs:
        (base.targetPkgs pkgs)
        ++ (with pkgs; [
          clang
          lld
          cmake
          ninja
          git
          git-lfs
          python3
          dotnet-sdk_8
          nss
          openssl
          zlib
        ]);
      profile = ''
        export FHS=1
        export UE_ENGINE_BIN=$HOME/Repos/unreal-engine/Engine/Binaries/Linux
        export LD_LIBRARY_PATH=$UE_ENGINE_BIN:$LD_LIBRARY_PATH
      '';
      runScript = "bash";
    }
  );
```
5.7 isn't quite ready for wayland yet, you can't drag and drop anything since they don't create windows with the correct labels or something.
