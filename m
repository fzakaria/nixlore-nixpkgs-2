From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-config is unusable with static libraries and cross compilation
Date: Thu, 02 Dec 2021 04:01:29 +0000
Message-ID: <148117.c984271541@nixpkgs.nixlore.dev>
In-Reply-To: <148117@nixpkgs.nixlore.dev>
References: <148117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148117#issuecomment-984271541
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is in one of our downstream patches:

https://github.com/NixOS/nixpkgs/blob/971b383a28f4baee8ea3931af4840fa221929fd6/pkgs/development/compilers/llvm/12/llvm/outputs.patch#L20-L21

We should probably be overriding the ActiveLibDir unconditionally, without regard for WantShared. (I think it was originally done this way due to discussion in https://github.com/NixOS/nixpkgs/issues/18840 regarding keeping the static libraries in a separate output. Since static+shared libraries are all in the `lib` output now, it seems correct to do this unconditionally.)
