From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Fri, 03 Mar 2023 11:32:54 +0000
Message-ID: <219239.c1453392484@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-1453392484
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That kernel param shouldn't change anything wrt initrd, but it looks like you missed `boot.initrd.kernelModules = [ "i915" ]` when copying from nixos-hardware (see [`common/gpu/intel/default.nix`](https://github.com/NixOS/nixos-hardware/blob/77de4cd09db4dbee9551ed2853cfcf113d7dc5ce/common/gpu/intel/default.nix) which gets (indirectly) imported by the framework module)

Does adding that help?
