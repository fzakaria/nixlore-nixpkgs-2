From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Wed, 13 Sep 2023 15:41:14 +0000
Message-ID: <254915.c1717880397@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1717880397
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea behind this looks fine to me, but I'll give it a more thorough review late today. Thank you!

It kinda sucks libwebp-sys2 doesn't even bother trying `pkg-config` when on cross before deciding to just statically build their vendored libwebp... (since it _would_ theoretically just work fine for us)

Edit: Wait wouldn't this fail for cross build/host pairs where `stdenv.buildPlatform.canExecute stdenv.hostPlatform` (e.g. `x86_64`->`i686`)?
