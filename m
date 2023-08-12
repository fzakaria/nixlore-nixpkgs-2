From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotab: patch out unnecessary "import pip" in setup.py
Date: Sat, 12 Aug 2023 07:40:03 +0000
Message-ID: <248601.c1675767816@nixpkgs.nixlore.dev>
In-Reply-To: <248601@nixpkgs.nixlore.dev>
References: <248601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248601#issuecomment-1675767816
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thank you!

The `__darwinAllowLocalNetworking` attribute is actually a special one that [tells nix](https://github.com/NixOS/nix/blob/584ff408a4e2b6eb0d74989778c640a92089b6d4/src/libstore/build/local-derivation-goal.cc#L2108) to [add some values](https://github.com/NixOS/nix/blob/584ff408a4e2b6eb0d74989778c640a92089b6d4/src/libstore/build/sandbox-defaults.sb#L44) to the [Apple sandbox](https://reverse.put.as/wp-content/uploads/2011/09/Apple-Sandbox-Guide-v1.0.pdf) so that it's possible to connect to localhost when running a derivation on macOS with sandbox enabled. I've been running with the sandbox on, so I add these when I can so that tests pass locally for me. Hope this makes sense :)
