From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Tue, 30 May 2023 18:23:51 +0000
Message-ID: <235036.c1568878398@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1568878398
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are 2 components that definitely need more testing:
- `libcuda`, OpenCL and nvenc/nvdec depend on the new `libnvidia-pkcs11` and `libnvidia-pkcs11-openssl3` libraries. I've fixed the dependencies for the `openssl3` version, but there need to be testing to see if it tries to load the `openssl1_1` version and crashes.
  - Ideally we would be able to delete the non-`openssl3` version
- `libnvoptix` appears to depend on the hardcoded path `/usr/share/nvidia/nvoptix.bin`, I've installed it to `$out/share/nvidia/nvoptix.bin` for now but that definitely isn't the right place.
