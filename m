From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add libcxxabi include flag for LLVM
Date: Sun, 17 Sep 2023 22:25:13 +0000
Message-ID: <255488.c1722583417@nixpkgs.nixlore.dev>
In-Reply-To: <255488@nixpkgs.nixlore.dev>
References: <255488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255488#issuecomment-1722583417
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to consider whether we should do this or
> 
> `install -m 644 ../../${pname}/include/__cxxabi_config.h "$dev/include"` in `libcxxabi` `postInstall`, were already copying `cxxabi.h` in there

basically if we do this then we don't have to special case cxxabi in the wrapper and can benefit from the hook https://github.com/NixOS/nixpkgs/blob/fdebb755af09943202242371f0e5a79b6c7332c5/pkgs/build-support/cc-wrapper/setup-hook.sh#L71
