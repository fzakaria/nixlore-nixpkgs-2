From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Sat, 11 Nov 2023 21:19:06 +0000
Message-ID: <256230.c1806919744@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1806919744
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last push:
- droppe dthe "opengl" preset because I actually couldn't guarantee I'm mounting all of the required device nodes (say, nvidia ships a custom libgl, but it could be trying to open some device nodes other than /dev/video* because, wlellll, it's custom innt)
- renamed the presetn into "nvidia-gpu"
- the derivations still ask for what I'd call "interfaces" that the host needs to support, e.g. cuda (libcuda and the device nodes), vulkan (libvulkan and the devices), or opengl (libglx, libegl, libgbm and the devices) - as opposed to asking for vendors. It's the responsibility of the host declaring a feature support to actually provide the required software and hardware stack, and to mounts things properly in the sandbox
- restored the symlink support, now optional, which was required to make the non-overridden `pkgs.nix-required-mounts` "valid"; the nixos module still overrides the package, and disables the mostly untested symlink support
- restored the option of non-matching host/guest paths, which might be important for fhs distributions (you could mount driver libraries from /usr/lib/ to /run/opengl-driver/lib in the sandbox)

What I haven't done but I think would be appropriate is rewrite the defaults to only expose parts of `/run/opengl-driver/lib` instead of the whole directory
