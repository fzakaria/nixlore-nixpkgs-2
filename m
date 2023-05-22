From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Mon, 22 May 2023 08:27:11 +0000
Message-ID: <232861.r1436066400@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#pullrequestreview-1436066400
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't "enable Rust" at all.  It just adds a redundant way for a caller to override dependencies.  Packages should know their own dependencies, not force the caller to decide what they are.  If, in some special situation, the caller does need to override dependencies, they can already do that with `overrideAttrs`.

If you want to add Rust support for kernels to Nixpkgs, just add the dependencies normally.  You could gate it behind the existing `features` parameter to avoid adding the dependencies to kernels without useful Rust code in them, and then we can enable it by default once there are actual user-observable features that need Rust.
