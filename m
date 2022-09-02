From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch / pytorch-bin behave diffrently wrt cuda
Date: Fri, 02 Sep 2022 01:14:40 +0000
Message-ID: <189372.c1234958705@nixpkgs.nixlore.dev>
In-Reply-To: <189372@nixpkgs.nixlore.dev>
References: <189372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189372#issuecomment-1234958705
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure there's much to be done here. The binary Pytorch wheels ship with the redistributable CUDA binaries because that's how upstream has chosen to package them, and evidently Tensorflow's upstream didn't include them. Nixpkgs does not enable CUDA support in source builds by default, both because CUDA is unfree software so Hydra will not cache them anyway, and because CUDA toolkits cannot be redistributed with the source components.

You are welcome to build Pytorch from source with CUDA yourself simply by overriding with `cudaSupport = true;` but be warned this will take a few dozen CPU hours; less if you set the `cudaArchList` to only what you need for your specific card. Alternately, you can use the Nixpkgs CUDA maintainers cache as described [on the wiki](https://nixos.wiki/wiki/CUDA), or just use the binary distribution of Pytorch.
