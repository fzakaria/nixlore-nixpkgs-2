From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Sun, 17 Oct 2021 00:04:47 +0000
Message-ID: <141284.c945024016@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-945024016
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> trivially turn the option off in your own configuration.nix

While the process of turning the option off is fairly straightforward, figuring out what to turn off when starting with "zfs module is too large to fit into my `/boot`" or "why is building kernel requiring so much memory/disk space" is not. If there's a good way to inform the user they might want to turn this specific option off, then I'm comfortable with leaving this in for the prebuilt builds.

> if you're doing a local build of the kernel

Local builds don't necessarily happen _because_ of changes to the derivation. Testing changes to `nixpkgs` or using channels for which hydra hasn't cached the build for whatever reason are both also perfectly valid use-cases.
