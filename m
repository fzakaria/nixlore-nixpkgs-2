From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kernelTarget` attr is ignored in `buildKernel` (linux)
Date: Thu, 25 May 2023 23:12:12 +0000
Message-ID: <234084.c1563618723@nixpkgs.nixlore.dev>
In-Reply-To: <234084@nixpkgs.nixlore.dev>
References: <234084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234084#issuecomment-1563618723
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm currently focusing on just one, but eventually, I want to build two "standalone" kernels - one for the host os and one for the guest os - "standalone" in the sense that they won't be used as part of a nixos installation, but a custom one.
These are sort of like two environments I need to maintain.
In addition to that, I also have a nix shell defined with the same flake (`devShells`), that is intended to be usable on the system I develop on - and this is the third nixpkgs environment I need to maintain.

So, ultimately I think what would make sense would be to have the "default" nixpkgs import what I use in the `devShells`, and two new imports, one for each "standalone" kernel.
