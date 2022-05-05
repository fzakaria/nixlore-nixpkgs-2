From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building singularity container very slow
Date: Thu, 05 May 2022 15:14:52 +0000
Message-ID: <171551.c1118680814@nixpkgs.nixlore.dev>
In-Reply-To: <171551@nixpkgs.nixlore.dev>
References: <171551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171551#issuecomment-1118680814
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test ran very quickly for me as well, so I must have been wrong about what's eating the time. It must be the copy loop

https://github.com/NixOS/nixpkgs/blob/777a4ba508c9500d85f4e6b2d98d15a9da1a01a3/pkgs/build-support/singularity-tools/default.nix#L76

I'm a bit surprised, I guess the qcow2 file doesn't preallocate the space and grows as the data gets copied in (hence why I was seeing the size of the qcow2 file grow over time). I checked the size of the references in the `<hash>-runtime-deps` file produced by `writeReferencesToFile` and it's 25G, still doesn't account for the many hour runtime I don't think.
