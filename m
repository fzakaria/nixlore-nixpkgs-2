From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure of LLVM build from source (missing zlib module)
Date: Mon, 09 Nov 2020 04:08:10 +0000
Message-ID: <102195.c723741954@nixpkgs.nixlore.dev>
In-Reply-To: <102195@nixpkgs.nixlore.dev>
References: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195#issuecomment-723741954
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it fail in the check phase? In that case adding something like
```nix
llvm = prev.llvm.overrideAttrs (oldAttrs: { doCheck = false; })
```
to your overlay (optimization.nix) should work.
