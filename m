From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Thu, 18 Nov 2021 17:17:22 +0000
Message-ID: <146382.c973079545@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-973079545
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi With the stdenv patch, does ff work on both parents of the merge commit but not the commit itself?

@shlevy, correct. Re-tested again just in case:

- 703ffa2^0: 703ffa2 - crash
- 703ffa2^1: 8f5da90 - ok
- 703ffa2^2: a24ac87 - ok
- 703ffa2^3: <invalid, only 2 parents>

Note that these two branches contain about 2 weeks of commits. One of them is a `firefox: 93 -> 94` update, another is an `llvm: 12 -> 13` update. This merge mixes both together and firefox does not seem to work.
```
$ git merge-base a24ac8 8f5da9
7f99acb9f43b0da8000e4601d2e97304914f7317

$ git shortlog 7f99acb9..8f5da9 | egrep 'rust:|firefox:|llvm'
      rust: 1.56.0 -> 1.56.1
      llvmPackages_latest: 12 -> 13
      Merge pull request #140783 from primeos/llvmPackages_latest
      doc/rust: add documentation for feature options
$ git shortlog 7f99acb9..a24ac8 | egrep 'rust:|firefox:|llvm'
      firefox: 93.0 -> 94.0
      rustc: Expose llvmPackages set used to build rustc
      firefox: Use llvmPackages exposed by rustc
```
`$ gitk $(git merge-base a24ac8 8f5da9)..703ffa` is a full picture of all the commits involved.

Anecdotally I tried to disable lto with `ltoSupport = false` and got working `firefox` (but I suspect it also flips to `gcc` in that case). Would be nice if `ltoSupport` controlled just `lto` aspect and not the rest of toolchain.
