From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dynamic Magma with `cudaSupport`
Date: Fri, 23 Jun 2023 01:23:27 +0000
Message-ID: <239237.c1603505640@nixpkgs.nixlore.dev>
In-Reply-To: <239237@nixpkgs.nixlore.dev>
References: <239237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239237#issuecomment-1603505640
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe? My knowledge of linking is very basic (covered briefly in an undergrad course on systems programming) and certainly didn't involve stuff like this.

From the errors I've been getting, it seems very much like we're butting into the 2GB limit the default code model specifies.

When we hit this previously (<https://github.com/NixOS/nixpkgs/issues/220357>) I fixed it by compressing the fat binaries produced by NVCC. All that did was give us a little more headroom :(
