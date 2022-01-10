From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assimp: 5.0.1 -> 5.1.3, split outputs
Date: Mon, 10 Jan 2022 00:27:42 +0000
Message-ID: <148596.c1008456795@nixpkgs.nixlore.dev>
In-Reply-To: <148596@nixpkgs.nixlore.dev>
References: <148596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148596#issuecomment-1008456795
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assimp doesn't work correctly with split outputs. This is causing build failures for me:
```
CMake Error in src/rviz/CMakeLists.txt:
  Imported target "assimp::assimp" includes non-existent path

    "/nix/store/sx2hx6xmd738zfx1bg1x0dzpx19kgfyx-assimp-5.1.3/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

At minimum https://github.com/assimp/assimp/blob/c882731688252cc4c1e941bcaf82d4ddf76476f8/code/CMakeLists.txt#L1180 needs to be fixed, but there may be other places as well.
