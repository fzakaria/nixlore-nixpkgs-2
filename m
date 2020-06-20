From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia fails to build on unstable
Date: Sat, 20 Jun 2020 11:14:34 +0000
Message-ID: <90459.c646980830@nixpkgs.nixlore.dev>
In-Reply-To: <90459@nixpkgs.nixlore.dev>
References: <90459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90459#issuecomment-646980830
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo: How are you using your Nvidia drivers - just something like `services.xserver.videoDrivers = [ "modesetting" "nvidia" ];`?

I've had that issue before too (patch being seemingly ignored), and - in my case - it was caused by Nvidia being loaded _twice_, in different versions (I was doing ` OPENCL_VENDOR_PATH = "${pkgs.linuxPackages.nvidia_x11}/etc/OpenCL/vendors";` somewhere inside my `configuration.nix` instead of referring to `pkgs.linuxPackages_latest`).
