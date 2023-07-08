From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Sat, 08 Jul 2023 19:05:54 +0000
Message-ID: <242050.c1627468754@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#issuecomment-1627468754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> jetson capabilities are tied to aarch64-linux

Oh, I see. So we might want to

- introduce a separate package set, e.g. `cudaPackages_jetson`, where `cudaFlags` only contain `sm_62`, `sm_72`, and `sm_87`,
- and have the `cudaPackages` attribute default to linux-sbsa for aarch64 devices

> we need to ... Ensure cudaFlags verifies that capabilities for Jetson and non-Jetson devices are not mixed

Is it that we need this, or is it something "nice to have"?

> Unlike other GPUs which can be slotted into both x86_64 or SBSA (ARM) servers

I think I finally get it, thanks! SBSA binaries are for when we wire a pci-e gpu to a generic aarch64 host?
