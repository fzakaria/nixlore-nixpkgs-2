From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Wed, 27 Jan 2021 23:07:51 +0000
Message-ID: <109013.c768637869@nixpkgs.nixlore.dev>
In-Reply-To: <109013@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#issuecomment-768637869
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error while building this:
```
error: --- EvalError ------------------------------------------------------- nix
at: (28:13) in file: /home/pachums/.cache/nixpkgs-review/pr-109013/nixpkgs/pkgs/os-specific/linux/isgx/default.nix

    27|     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    28|     "ARCH=${stdenv.hostPlatform.platform.kernelArch}"
      |             ^
    29|   ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [

attribute 'platform' missing
(use '--show-trace' to show detailed location information)
```
I think this will get fixed by @lzmartinico's suggestion
