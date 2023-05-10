From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Wed, 10 May 2023 03:03:12 +0000
Message-ID: <230851.c1541258287@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1541258287
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SingularityCE Admin Guide says

If the value of nvidia-container-cli path is empty, SingularityCE will look for the binary on $PATH at runtime.

https://docs.sylabs.io/guides/3.11/admin-guide/configfiles.html#experimental-nvidia-container-cli-support

It should work as long as `nvidia-container-cli` is found in the run-time `PATH`, even when `nvidia-container-cli path` is not set. As nvidia-container-cli is alredy included in the PATH-prefixing wrapper, we shouldn't have to set the `nvidia-container-cli path`.
