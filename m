From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sun, 24 Sep 2023 16:41:06 +0000
Message-ID: <251898.rc1335215253@nixpkgs.nixlore.dev>
In-Reply-To: <251898.patch.8da771560c5d@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev> <251898.patch.8da771560c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#discussion_r1335215253
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -77,19 +77,6 @@ let
> [...]
> -    nativeBuildInputs = [ dtc ];
> -
> -    buildCommand = ''
> -      $CC -E -nostdinc -I${getDev cfg.kernelPackage}/lib/modules/${cfg.kernelPackage.modDirVersion}/source/scripts/dtc/include-prefixes -undef -D__DTS__ -x assembler-with-cpp ${f} | \
> -        dtc -I dts -O dtb -@ -o $out
> -    '';
> -  }) {};
> -

This first commit (temporarily) breaks things because `compileDTS` is no longer in scope when it's used in `withDTBOs`. It also doesn't update the call to provide the right `name`. It looks like both of these are present in the next commit.

Generally speaking, splitting up commits like this is good for readability, but you should make sure that each commit can be taken independently. The tree at each commit should work without errors, pass tests, etc. You can use `git rebase -i` and similar commands to edit your earlier commits.
