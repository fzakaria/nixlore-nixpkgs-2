From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustc: build with jemalloc"
Date: Thu, 22 Sep 2022 04:04:41 +0000
Message-ID: <192328.c1254494297@nixpkgs.nixlore.dev>
In-Reply-To: <192328@nixpkgs.nixlore.dev>
References: <192328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192328#issuecomment-1254494297
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After actually reading the comment I was basing this off of (https://github.com/rust-lang/rust/issues/92173#issuecomment-1084957372), it looks like my idea (building rustc with the 11.0 SDK and system allocator) probably won't fix this.

We could always give it a try (https://github.com/winterqt/nixpkgs/commit/b34decf9adadd8a38337ba4271ac8f84416c04d0), but sadly it looks like we either have to fix compiling jemalloc under Rosetta (I may take a stab at this, though I have no idea what I'm doing), keep a native x86_64-darwin builder around (and use jemalloc), or use the system allocator (and maybe run into random crashes (see https://github.com/rust-lang/rust/issues/92173)). I say these are the only options because it looks like the SDK bump wouldn't even help here, as it wouldn't get us to Xcode 13.3. (I have no clue what SDK version these issues started at though, so...)
