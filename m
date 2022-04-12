From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 23:25:10 +0000
Message-ID: <168380.c1097350898@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1097350898
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm seeing the following differences between `cuda-packages-unsplit` and `cudatoolkit`:
* cudatoolkit has a `lib64` symlink directory that points to `lib`
* cudatoolkit has a `target-linux-x64` directory with some so's in it
* cudatoolkit has a `host-linux-x64` directory with some so's in it

Those seem to be the only differences that ought to be relevant AFAICT...

`target-*/host-*` directories appear to only relate to nsight:

https://github.com/NixOS/nixpkgs/blob/bb955f7b5929c5676a2d28f53ee014b61d155f23/pkgs/development/compilers/cudatoolkit/common.nix#L124-L125

So that seems less likely to me.

I just tried symlinking lib64 -> lib but that doesn't seem to work :(
