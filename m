From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Tue, 23 May 2023 09:20:44 +0000
Message-ID: <232861.c1558888874@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1558888874
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this actually a problem in practice? Are there any problems when using the versions of Rust and bindgen in Nixpkgs?

Yes, it is. For example, with the latest Rust-for-Linux state and the latest nixpkgs state, the build fails as rust-bindgen is too new and there were breaking changes. It is a hard build fail, in fact. However, if I downgrade rust-bindgen to an older version, (0.59.2 instead of 0.65.1), it works.

But as I can just pass the proper version with `.override` to the `manualConfig` derivation, this is fixable. Because of that, Rust support in `manualConfig` should be optional - at least for now.

As you already mentioned, I try what I can get with the `features` parameter. I have to take a deeper look into it.
