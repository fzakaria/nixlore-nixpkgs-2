From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.jaxlib: NVIDIA GPU not detected correctly
Date: Tue, 25 Jan 2022 22:41:40 +0000
Message-ID: <156767.c1021676939@nixpkgs.nixlore.dev>
In-Reply-To: <156767@nixpkgs.nixlore.dev>
References: <156767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156767#issuecomment-1021676939
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `tensorflow` see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tensorflow/default.nix#L16 and https://github.com/ndl/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L9629, for `pytorch` it's https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytorch/default.nix#L2 and https://github.com/ndl/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L8130 respectively.

TL;DR: both of them define aliases `<package>WithCuda`, `<package>WithoutCuda` and just `<package>` where `<package>` uses `pkgs.config.cudaSupport` - which, I think, is `false` by default => if somebody depends just on `<package>`, they use non-CUDA version.

Note also that the comment from TF derivation highlights the fact that enabling CUDA by default would make the packages unfree - not sure how problematic that is (= will break them for everybody who doesn't have `allowUnfree` enabled in local config?), just wanted to mention it explicitly.
