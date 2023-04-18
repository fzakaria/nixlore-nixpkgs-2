From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gst-plugins-rs: init at 0.10.7, mopidy-spotify: re-init at unstable-2023-04-21
Date: Tue, 18 Apr 2023 14:54:09 +0000
Message-ID: <225143.c1513298678@nixpkgs.nixlore.dev>
In-Reply-To: <225143@nixpkgs.nixlore.dev>
References: <225143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225143#issuecomment-1513298678
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the main Rust derivation not be split up? This seems inconvenient for those who only want a few of the plugins, especially when cross-compiling from scratch due to the lack of binary caches.

That could probably be done, but some plugins rely on the meson logic and the use of cargo-c so it would be better to use those instead of `buildRustPackage`

I'll see if I can add an argument to specify a list of plugins to enable and otherwise enable all by default (e.g. so you could use `gst_all_1.gst-plugins-rs.override { plugins = [ "rtp" "webrtc" ]; }` for when you need plugins like you currently have now). Would that be acceptable?
