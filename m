From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix useDotnetFromEnv's DOTNET_ROOT detection
Date: Mon, 14 Aug 2023 20:38:01 +0000
Message-ID: <249091.c1678025041@nixpkgs.nixlore.dev>
In-Reply-To: <249091@nixpkgs.nixlore.dev>
References: <249091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249091#issuecomment-1678025041
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt it was because the original .NET packages used `makeWrapper` however it moves the original binary outside of `bin` and we copy from there, so I was re-applying the patch done by `buildDotnet` in `postFixup`:
https://github.com/NixOS/nixpkgs/blob/01dd4610f8aa23df5e80e7daf579797013e5d1c4/pkgs/development/compilers/dotnet/build-dotnet.nix#L86-L87
However as this is no longer done, I don't believe `makeWrapper` is needed anymore as now we `patchelf` it to add icu instead:
https://github.com/NixOS/nixpkgs/blob/fd91dcf3107361981d703f09e95fe02299b57ba3/pkgs/development/compilers/dotnet/build-dotnet.nix#L99-L112
