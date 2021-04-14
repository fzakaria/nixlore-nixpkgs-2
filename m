From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Wed, 14 Apr 2021 14:53:23 +0000
Message-ID: <107241.c819580969@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-819580969
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I found the infinite recursion, all of it occurs in `llvm/7/default.nix`, whenever `crossSystem.useLLVM = true;` is set.

`libcxxabi` -> `lldClangNoLibcxx` -> `targetLlvmLibraries.compiler-rt`
`compiler-rt` -> `libcxxabi` (takes it as an argument and puts it in `buildInputs` when compiling for darwin)

I'm not sure why we *don't* end up with this infinite loop when compiling on darwin for darwin.
