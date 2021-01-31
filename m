From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 17:10:31 +0000
Message-ID: <100655.c770415035@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770415035
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the expression a bit more, to add GL and Vulkan drivers, and I can now run 64-bit games. For 32-bit games, I tried an old trick of manually adding a Vulkan ICD pointing to the 32bit library, but it isn't working anymore. Apparently, pressure-vessel calls x86_64 capsule-capture-libs instead of i386, which results in an ABI mismatch. So, I'll question @smcv once more: What's the intended flow for 32bit games? Specifically, how do you get 32bit Vulkan drivers? As a reference, I tried looking at [this package](https://archlinux.org/packages/multilib/x86_64/lib32-nvidia-utils/)'s files, but it doesn't have an ICD file, just the library. How is the differentiation made?

Update:
Doing yet more research, this seems to be an nvidia issue, as the 32 bit Arch packages for AMD do have ICDs.
