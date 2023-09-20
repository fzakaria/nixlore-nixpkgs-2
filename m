From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Wed, 20 Sep 2023 14:19:21 +0000
Message-ID: <225912.c1727830017@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1727830017
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach is to have the test provide their own cuda drivers by defining them as nixos tests. Then you could use pci-passthrough to provide it with a real GPU to run the actual tests.

Configuring the qemu VM for passthrough could be done with a build hook to ensure only a single test per GPU can run, or if you formulate the tests as a flake you could use flake overrides to inject the configuration during CI.
