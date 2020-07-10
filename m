From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Fri, 10 Jul 2020 06:11:20 +0000
Message-ID: <92219.c656502703@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-656502703
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl We currently do a daily CI build against `nixos-unstable` and push those artifacts to cachix, so we're good about staying in sync. I'm a big fan of `nixpkgs`, this is just a case where the maintenance burden is already probably too much for me, and I do not want to sign myself up for anything that will make it harder. ROCm updates rapidly, let's say once a month, which involves new LLVM and new clang builds, along with all of their own pieces. How long it takes to update the nix packaging varies a lot -- it's not instantaneous as something usually breaks -- let's say two weeks. If the ROCm packages are not built on hydra, then we'll want to steer people to the cachix setup in any case since the build is so heavy.

I'm totally okay with someone mirroring things in `nixpkgs` as long as it doesn't preclude use of the overlay, but perhaps this is a case where we could talk about an external overlay in the `nixpkgs` manual? In some ways, I think NixOS is currently the best ROCm platform out there, but I do appreciate that my fork of an obscure overlay is not as visible as being in `nixpkgs` itself.
