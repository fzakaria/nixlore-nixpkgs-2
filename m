From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to work around dynamic linking problems caused by glibc updates
Date: Wed, 11 May 2022 09:16:03 +0000
Message-ID: <170897.c1123411177@nixpkgs.nixlore.dev>
In-Reply-To: <170897@nixpkgs.nixlore.dev>
References: <170897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170897#issuecomment-1123411177
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilescope As I understand, people want to avoid `export LD_PRELOAD` to strengthen purity, for instance if the software is newer than the host and needs a recent glibc to work, or a fixed glibc to avoid bugs coming from different versions. As you say, this comes at the high price of having issues when the distribution is newer than the installed packages, as the drivers will require a GLIBC that is too recent compared to the one hardcoded in the old sofware, leading to the `GLIBC_PRIVATE` error. In my opinion, I'd say that more errors comes from this last case, and I'd be in favor of changing the way nix works.

I don't know much of the internals of glibc, but I can imagine a generic solution that combines the best of both world (runnable on newer systems, and purity when running on older systems): if we wrap all packages, we could check in the wrapper the GLIBC version used by the drivers of the system. If the version is newer than the GLIBC used by the current system, then we `export LD_PRELOAD`, and if it is older or equal, then we do nothing more. Note that this comes at the price of wrapping all executables, but I don't see any other solution and I'm not skilled enough to understand the solution provided in https://github.com/NixOS/nixpkgs/issues/31189 and I have no idea if this works with libwayland-client.  Note that to handle wrappers correctly, we may also want to fix https://github.com/NixOS/nixpkgs/issues/150841
