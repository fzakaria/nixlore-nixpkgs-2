From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 20 Jul 2023 23:44:10 +0000
Message-ID: <225912.c1644792301@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1644792301
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"the driver currently in use" is a runtime (e.g. it makes sense in NixOS, but not in nixpkgs) concept, nix packages don't know anything about those at build time; this is the reason NixOS deploys driver-related libraries impurely at `/run/opengl-driver/lib` (otherwise it'd just have to rebuild each package on every system against its particular drivers). In short, you don't want to do that, the reliable solution is to resolve the symlinks in the pre-build-hook and in turn instruct nix to mount all the required paths, including `/run/opengl-driver/lib` and the nix store locations it points to

EDIT: you can reference "the (nvidia) driver currently in use" in NixOS as `config.boot.kernelPackages.nvidia_x11`/`config.hardware.nvidia.package`, and sorry this was a pretty lazy answer
