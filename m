From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Tue, 07 Mar 2023 13:07:07 +0000
Message-ID: <217084.c1458140039@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1458140039
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very much in favor of this PR.

> as it was mentioned since this number is uncompressed

Indeed.  The git history (which is what really matters) grows by less than 19MB.
<pre>
$ git clone -b import-cargo-lock-migration-poc https://github.com/winterqt/nixpkgs
$ git -C nixpkgs reset --hard a3c24f953573af4e6964f2f0099a34a9dc4ba236
$ mkdir clean-clone
$ cd clean-clone
$ git -C ../nixpkgs rev-parse HEAD
a3c24f953573af4e6964f2f0099a34a9dc4ba236
$ git clone --bare --single-branch --no-local ../nixpkgs
$ cd nixpkgs.git/
$ git gc
$ du -sk .
2715740 .
$ git -C ../nixpkgs rev-parse import-cargo-lock-migration-poc
b2045f8adb5b836eaee7740d310e6c15a00eda24
$ git fetch ../nixpkgs import-cargo-lock-migration-poc
$ git gc
$ du -sk .
2734548 .
$ dc
10k
2734548 2715740-f
18808
</pre>

`Cargo.lock` encodes the same information as `haskell-packages.nix` (12MB!).  Can we not do for Rust what we already do for Haskell?  Lua (rocks) does the same thing, but for a much smaller ecosystem.  I'm sure there are other examples.  If TOML offends people, vendor `nix eval 'builtins.parseTOML Cargo.lock'` instead.

Not having IFD-free eval-time access to the contents of `Cargo.lock` is a huge source of pain.  Right now [we can't override `buildRustPackage` dependencies](https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/8) without resorting to [ugly hacks like `cargo update --offline`](https://github.com/NixOS/nixpkgs/pull/187838).

Nixpkgs is supposed to contain copies of the dependency graphs of its packages, in eval-time-manipulatable form.  Usually that means hand-transcription into Nix source code.  For `buildRustPackage` it means ~`Cargo.toml`~`Cargo.lock`.
