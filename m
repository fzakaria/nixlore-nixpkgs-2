From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript marked as unsupported on aarch64-darwin
Date: Fri, 29 Jul 2022 04:10:22 +0000
Message-ID: <183481.c1198859956@nixpkgs.nixlore.dev>
In-Reply-To: <183481@nixpkgs.nixlore.dev>
References: <183481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183481#issuecomment-1198859956
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would someone from @NixOS/darwin-maintainers be able to weigh in on this?

The question is about the derivation for the PureScript compiler:

https://github.com/NixOS/nixpkgs/blob/79f4249f74224e77601a5d20634db09829feb7e0/pkgs/development/compilers/purescript/purescript/default.nix

As you can see in the derivation, we're patchelf'ing a pre-built binary.  There are two possible binaries, a `x86_64-darwin` binary, and an `x86_64-linux` binary, both of which are marked as supported platforms:

https://github.com/NixOS/nixpkgs/blob/79f4249f74224e77601a5d20634db09829feb7e0/pkgs/development/compilers/purescript/purescript/default.nix#L65

But @justinwoo and @jbuchermn are reporting that the `x86_64-darwin` binary works fine on `aarch64-darwin`.  So in this case, what is the appropriate way to write `meta.platforms` for PureScript?  Should we add `aarch64-darwin`?  Or are end-users expected to somehow setup their `/etc/nix/nix.conf` in a way that just enables both `x86_64-darwin` and `aarch64-darwin` to be used?

(I don't know anything about OSX)
