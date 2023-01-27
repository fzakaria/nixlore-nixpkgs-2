From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect URL to the NVIDIA Vulkan beta driver in nixos-unstable.
Date: Fri, 27 Jan 2023 12:08:14 +0000
Message-ID: <211413.c1406410451@nixpkgs.nixlore.dev>
In-Reply-To: <211413@nixpkgs.nixlore.dev>
References: <211413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211413#issuecomment-1406410451
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, you may set:
```
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.vulkan_beta.overrideAttrs (_: { src = pkgs.fetchurl { ... }; })
```
(disclaimer: did not test, could be wrong)
