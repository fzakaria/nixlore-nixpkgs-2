From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 5.14.1
Date: Sun, 19 Sep 2021 04:17:19 +0000
Message-ID: <137507.c922412757@nixpkgs.nixlore.dev>
In-Reply-To: <137507@nixpkgs.nixlore.dev>
References: <137507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137507#issuecomment-922412757
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be able to do
```nix
{
  hardware.nvidia.package = pkgs.linuxPackages_latest.nvidia_x11.overrideAttrs (_: { patches = ...; });
}
```

Or maybe you'd need to use `boot.kernelPatches` /  `pkgs.linuxPackages_latest.extend`?

I realize the above isn't super detailed (sorry), and I unfortunately can't test any of it right now but I feel like one of those should work.
