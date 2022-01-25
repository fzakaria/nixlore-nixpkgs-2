From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.jaxlib: NVIDIA GPU not detected correctly
Date: Tue, 25 Jan 2022 21:15:56 +0000
Message-ID: <156767.c1021615665@nixpkgs.nixlore.dev>
In-Reply-To: <156767@nixpkgs.nixlore.dev>
References: <156767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156767#issuecomment-1021615665
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the investigation / debugging! Note that just moving `jaxlib` from `propagatedBuildInputs` to `checkInputs` might be not sufficient - IIRC I've already removed `jaxlib` in all packages that didn't explicitly require it in `setup.py`, but some packages do. I'm not sure if putting it just to `buildInputs` would work to silence the setup and avoid propagation, but if not - several packages might need patches that remove `jaxlib` from the list of their explicit requirements in `setup.py`.

In general, I'm not 100% what's the best approach here, though, as the situation with `tensorflow` is actually similar - and some packages depend on it as well. In my local setup I typically just override both `jaxlib` and `tensorflow` globally in the overlay with the GPU-enabled version, thus injecting them everywhere and consistently.
