From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: add jetson support
Date: Sat, 08 Jul 2023 19:26:11 +0000
Message-ID: <242050.c1627472722@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050#issuecomment-1627472722
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it that we need this, or is it something "nice to have"?

If we continue to use only a single `cudaPackages` package set and choose the redistributable based on selected capabilities, I'm of the opinion that it is something that we need to have. Consider the case where we have mixed capabilities and

- the `hostPlatform.system` is `aarch64-linux`:
  - We'll be using the Jetson redistributables, which do not support other capabilities
- the `hostPlatform.system` is not `aarch64-linux`:
  - We'll be using non-Jetson redistributables, which do not support Jetson capabilities

If we introduce a `cudaPackages_jetson` package, what would you envision happening with `cudaFlags`? Would it be the same as `cudaPackages.cudaFlags`, but only allow `config.cudaCapabilities` to contain capabilities for Jetson devices? If so, my understand is that using packages from `cudaPackages_jetson` would trigger a check to make sure only Jetson capabilities are requested by `config.cudaCapabilities`.

> I think I finally get it, thanks! SBSA binaries are for when we wire a pci-e gpu to a generic aarch64 host?

Yes -- apparently SBSA is the name of a specification for ARM-based servers <https://en.wikipedia.org/wiki/Server_Base_System_Architecture>.
