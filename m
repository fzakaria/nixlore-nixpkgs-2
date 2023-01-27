From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 27 Jan 2023 22:24:57 +0000
Message-ID: <194634.c1407137207@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1407137207
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay, again.

I couldn't reproduce #193636 (the test case in #151879 passes and I don't see the extra header dirs on macOS or Linux) so I think this PR is pretty much ready.

I'm waiting on builds to finish for:
  - [x] `aarch64-linux`
  - [x] `aarch64-darwin`
  - [x] `x86_64-linux`
  - [x] `x86_64-darwin`
  - [x] `i686-linux`
  - [ ] `armv7l-linux`
    + building on a Pi so this will take me a while; if anyone has access to a machine capable of running 32-bit ARM code (like the nix community aarch64 build box)  and is willing to test building the package set it'd be much appreciated!

Additionally, I'm testing that:
  - [x] the packages in [this script](https://gist.github.com/rrbutani/32db35ba9fe0f2183aab3d8f8410ce89) _eval_ (cross compiling LLVM + using LLVM as a cross-compiler)
    + with the exception of using LLVM as a cross-compiler on darwin which runs into infinite recursion issues that I haven't been able to get to the bottom of
    + i.e.:
       * `nix path-info  --file ./test.nix --derivation`
       * `nix path-info  --file ./test.nix --derivation --arg systems '[ "aarch64-darwin" "x86_64-darwin" ]' --arg testStdenvPackages '[]'`
  - [ ] `pkgsCross.x86_64-freebsd.boost` builds from an `x86_64-linux` host where `llvmPackages` has been overridden to point to `llvmPackages_15`
    + this builds as of #211230 and I want to make sure I replicated those changes correctly
    + i.e. `nix build --expr '(import ./. { system = "x86_64-linux"; overlays = [(f: p: { llvmPackages = f.llvmPackages_15; })]; }).pkgsCross.x86_64-freebsd.boost'`
    + this is currently stuck, http://anoncvs.netbsd.org seems to be down?
      * trying: anoncvs.fr.NetBSD.org
      * nevermind, this was just firewall/proxy stuff
    + this is currently broken in `libcxx`; investigating..
  - [ ] `pkgsStatic.llvmPackages_15` on `x86_64-linux`
    + about half of this is currently broken..

----

I've opened a tracking issue for the follow-up work to this PR: #213033; I'll fill in that issue and open a (draft, contingent on this PR getting merged) follow-up PR bumping `llvmPackages_latest` on staging later today.
