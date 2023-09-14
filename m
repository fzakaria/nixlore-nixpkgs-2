From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 01:29:29 +0000
Message-ID: <254915.c1718559555@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1718559555
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it actually checks `pkg-config` first in all but the case where the Cargo `static` feature is enabled on the crate, so I misread the `build.rs` initially. We do not I think enable the `static` crate feature for `stdenv.hostPlatform.isStatic` anyway for Rust, just add `-C target-feature=+crt-static` to `RUSTFLAGS`. And gst-plugins-rs does not add the `static` feature either afaict (also this is probably never gonna successfully statically build in nixpkgs anyway, without a lot of effort, because too much gobject stuff to untangle...)

So I _think_ it should never be using the vendored `libwebp` in gst-plugins-rs in nixpkgs and we can just unconditionally run this `installCheck` (since it also does not depend on native code execution, although cross forces it off anyway in `stdenv.mkDerivation` for legacy reasons...)
