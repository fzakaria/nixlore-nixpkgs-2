From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Tue, 20 Dec 2022 23:54:33 +0000
Message-ID: <204125.c1360505147@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1360505147
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cidkidnix that shouldn't be necessary for a 32-bit build; nixpkgs' cross-compilation package set "splicing" mechanism should be feeding in dependencies from the appropriate package set. It works fine for me just altering mesa's `callPackage` args to take LLVM 15 & disable OpenCL in `pkgs/top-level/all-packages.nix`.

While I would usually suspect that for some reason 64Bit elfs/so's were being fed into the i686Linux build causing the linker to freak out. I thought splicing should've resolved this for me (as I'm aware of splicing) but it did not.

also good point @LunNova, didn't think of making a function to make it a bit easier

EDIT: to note I have a somewhat weird overlay setup which might be causing some of the splicing issues
