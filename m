From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Tue, 22 Nov 2022 09:34:53 +0000
Message-ID: <201268.c1323369332@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1323369332
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stephank FYI I tried to pass in cctools to get an absolute path to `otool`, but it just caused horrific breakages. I didn't look into it much, but the build stdenv wasn't able to compile its test programs because the C headers were messed up.

Yeah, directly including `cctools` as an input will almost always fail. The tools normally have wrapped versions already in `PATH`, and the wrappers ensure all the Nix-specific search paths are present. Adding `cctools` as an input puts unwrapped tools in `PATH` before the wrapped tools.

But this is about the `stdenvBootstrapTools` issue, right?

I was able to get a shell for the failing derivation, and the issue is that `aarch64-darwin` is bootstrapped from `x86_64-darwin`, so the tools all have target prefixes like a cross toolchain. I think we can fix the build by simply doing `${targetPrefix}otool`. (We already do this for `install_name_tool` everywhere I believe.)

I can make a PR for that, but would have to wait for this one to go through. You could also add it to this branch, if you want.
