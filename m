From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr: use latest Rust
Date: Fri, 30 Apr 2021 21:24:15 +0000
Message-ID: <121290.c830407471@nixpkgs.nixlore.dev>
In-Reply-To: <121290@nixpkgs.nixlore.dev>
References: <121290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121290#issuecomment-830407471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it would be nice to remove rust_1_45 at some point to save some bytes and build time.

Anyways, I found the difference between firefox-esr and thunderbird: thunderbird is built with the `--enable-rust-simd` compile flag, while firefox(-esr) isn't. 

My proposal: Disable it for thunderbird now so we can remove rust_1_45, and enable this flag for more recent firefox (and eventually thunderbird) versions.

I already confirmed that it builds and runs fine with latest rust and without this compile flag. Does this plan sound good to you otherwise?
