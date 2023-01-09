From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 09 Jan 2023 18:00:19 +0000
Message-ID: <194634.c1376030823@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1376030823
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things I noticed.

1. `llvmPackages_latest` needs to be set to 15
2. `mesa` won't build with llvm 15 because it needs `spirv-llvm-translator` to be version 15, and even with that it seems to fail to build for some reason.
3. Also that `spirv-llvm-translator` thing has the wrong download hash for version 15 in `pkgs/development/compilers/spirv-llvm-translator/default.nix`. I got `hash = "sha256-OsDohXRxovtEXaWiRGp8gJ0dXmoALyO+ZimeSO8aPVI=";`
