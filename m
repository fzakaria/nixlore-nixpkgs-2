From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: aarch64-darwin support
Date: Wed, 29 Sep 2021 18:54:06 +0000
Message-ID: <139769.c930454362@nixpkgs.nixlore.dev>
In-Reply-To: <139769@nixpkgs.nixlore.dev>
References: <139769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139769#issuecomment-930454362
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here's the issue:
https://github.com/compass-rs/sass-rs/blob/2af5d795f3800a651a5b3f99a5a296d916bc9bd7/sass-sys/build.rs#L80

The `build.rs` tries to find an existing libsass first, then compiles its own if it can't find it, which fails due to missing libc(?)

I believe we should include Nixpkgs libsass unconditionally, instead of just doing so on Darwin. I'll make a PR doing so if everyone agrees.
