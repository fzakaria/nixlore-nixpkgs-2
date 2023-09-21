From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Thu, 21 Sep 2023 23:32:45 +0000
Message-ID: <119856.c1730489104@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-1730489104
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did 2 tests:
- Booting the generated `x86_64-linux` image in the `VM.Standard.E2.1.Micro` instance
- Booting the generated `aarch64-linux` image in the `VM.Standard.A1.Flex` instance

Both took a while to be reachable through SSH (a few minutes VS a few seconds in the official images from OCI), but they work well enough to give most people a start point.

While most people are probably more interested in the `aarch64-linux` images, I have had more success using the [Kexec tarballs from nixos-anywhere](https://github.com/nix-community/nixos-images#kexec-tarballs) (contrary on what the README says, you can use those images like a Live environment without nixos-anywhere). I also tested nixos-anywhere itself and it works fine, and probably my recommended way if you want to do so.

However, for the `VM.Standard.E2.1.Micro` the Kexec is simply too big to work, so this image still makes sense for those cases. Keep in mind that the 1GB of RAM restriction really hurts most NixOS setups, and you will need probably need to setup some swap space to make anything build in this environment.
