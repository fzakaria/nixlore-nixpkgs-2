From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Mon, 06 Mar 2023 21:39:57 +0000
Message-ID: <217084.c1457041653@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1457041653
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skimmed through the recording, seems like the size increase is the biggest drawback that was brought up. A few things I want to explore/clear up:

The 32.6MiB shouldn't be as big of impact on the tarball size, as it was mentioned since this number is uncompressed, and there are quite a lot of repetition like `source = "registry+https://github.com/rust-lang/crates.io-index"` that should be quite efficiently compressed.

Another thing we can look into is minifying the lock files, in addition to the aforementioned `source = ...`s, there are things like `dependencies` that can be removed from these lock files
  for example, an entry like this
```toml
[[package]]
name = "aes"
version = "0.7.5"
source = "registry+https://github.com/rust-lang/crates.io-index"
checksum = "9e8b47f52ea9bae42228d07ec09eb676433d7c4ed1ebdf0f1d1c29ed446f1ab8"
dependencies = [
 "cfg-if",
 "cipher",
 "cpufeatures",
 "opaque-debug",
]
```
can ideally be minified to something like this
```toml
[[p]]
n="aes"
v="0.7.5"
h="9e8b47f52ea9bae42228d07ec09eb676433d7c4ed1ebdf0f1d1c29ed446f1ab8"
```
which is a >60% decrease in size

Another thing to consider is that the vendor tarballs `fetchTarball` creates are large compared to just symlinks which `importCargoLock` does, and the process of obtaining the hash is rather time consuming.
