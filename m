From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Thu, 05 Oct 2023 00:33:51 +0000
Message-ID: <258328.rc1346629086@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1346562118@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1346562118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1346629086
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix b/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix
> @@ -0,0 +1,69 @@
> [...]
> +  extraPostInstall = ''
> +    mkdir -p $out/bin
> +    mv bin/mlir-tblgen $out/bin
> +  '';
> +
> +  checkTargets = [ "check-${targetName}" ];
> +  requiredSystemFeatures = [ "big-parallel" ];
> +  isBroken = true; # `DebugTranslation.cpp:139:10: error: no matching function for call to 'get'`

I'm very confused as well. ROCm is a very fast-moving target, guess they didn't notice the issue was in a release version.
Maybe we'll see a patch version addressing it soon lol?
