From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucx: enableCuda in an overlay causes infinite recursion
Date: Thu, 22 Jun 2023 18:48:20 +0000
Message-ID: <239182.c1603150124@nixpkgs.nixlore.dev>
In-Reply-To: <239182@nixpkgs.nixlore.dev>
References: <239182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239182#issuecomment-1603150124
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I think I figured out the PyTorch failure. Not sure about the others/unable to reproduce.

I suspect that your CI managed to grab a commit in-between when CUDA 11.8 was made the default (which broke dynamically linked Magma due to the binary size increase) and when I made Magma default to static builds for CUDA.
