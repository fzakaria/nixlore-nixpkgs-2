From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Mon, 19 Jun 2023 03:28:37 +0000
Message-ID: <224927.c1596439051@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1596439051
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll check out the `tiny-cuda-nn` breakage, that's odd.

On a semi-related note, moving to 11.8 without dropping any of the GPUs we currently include in the default capabilities will cause Magma to fail to link (because it tips the binary over 2GB), breaking PyTorch. 

This was most recently fixed by passing `-Xfatbin=-compress-all` (https://github.com/NixOS/nixpkgs/pull/220402), but I don't know what we can do as a fix other than

1. Dropping some capabilities from the default set
2. Trying to find a way to link larger binaries (perhaps the `-m64` flag?)
