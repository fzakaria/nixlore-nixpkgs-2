From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Tue, 07 Sep 2021 10:32:08 +0000
Message-ID: <121903.c914190604@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-914190604
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's [the patchset on qemu-devel](https://patchwork.kernel.org/project/qemu-devel/list/?series=502533&state=%2A&archive=both) to use vmnet.framework I mentioned.

There are also [more FAQ-style details over there](https://github.com/lima-vm/vde_vmnet), at a project whose intent is to handle the [vmnet.framework](https://developer.apple.com/documentation/vmnet) part out of the qemu process (as the patchiest aims to include), so that it doesn't need the entitlements nor being root (when the binary is not signed nor has com.apple.vm.networking).
