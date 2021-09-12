From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 5.14.1
Date: Sun, 12 Sep 2021 18:48:34 +0000
Message-ID: <137507.c917689452@nixpkgs.nixlore.dev>
In-Reply-To: <137507@nixpkgs.nixlore.dev>
References: <137507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137507#issuecomment-917689452
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is usually the case when a new kernel release happens (for example, see https://github.com/NixOS/nixpkgs/issues/130130). You can either use an older kernel for a bit until it's fixed, e.g.
```
boot.kernelPackages = pkgs.linuxPackages_5_13;
```
…or you could try patching it. There seems to be a patch for 5.14 [here](https://github.com/Frogging-Family/nvidia-all/blob/master/patches/kernel-5.14.patch) if you're interested.
