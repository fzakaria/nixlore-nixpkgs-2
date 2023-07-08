From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Sat, 08 Jul 2023 18:39:41 +0000
Message-ID: <242050.c1627455982@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#issuecomment-1627455982
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I definitely need to take out the multi-arch stuff from that PR; it's a can of worms. Here's a summary of what I've learned:

Both the Linux 4 Tegra (Jetson devices, NVIDIA redist manifests refer to this as `linux-aarch64`) and SBSA (server-grade ARM setups, referred to as `linux-sbsa`) are effectively `aarch64-linux`. However, the packages are NOT interchangeable, as I understand it -- they're built with different configurations and target different hardware.

That means if we want to support both, we need to:

1. Ensure cudaFlags verifies that capabilities for Jetson and non-Jetson devices are not mixed
2. Choose the redist package to use depending on the capabilities present

For the first point: Unlike other GPUs which can be slotted into both x86_64 or SBSA (ARM) servers, Jetson capabilities are tied to `aarch64-linux`. If Jetson capabilities are present in `config.cudaCapabilities`, our [`hostPlatform.system`](https://nix.dev/tutorials/cross-compilation#specifying-the-host-platform) *must* be `aarch64-linux`. (That is, we must either be building on an `aarch64-linux` device, in which case our `buildPlatform` and `hostPlatform` are the same, or we are cross-compiling to `aarch64-linux` from a different platform.) Effectively: the presence of any Jetson capabilities in `config.cudaCapabilities` *necessitates* that we are both building for `aarch64-linux` *and* all capabilities in `config.cudaCapabilities` are Jetson capabilities.

For the second point: we must know whether we are building for Jetson so we can correctly decide whether to use the `linux-aarch64` or `linux-sbsa` redist package when our `hostPlatform` is `aarch64-linux`.
