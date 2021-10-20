From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 20 Oct 2021 16:58:43 +0000
Message-ID: <140792.c947856599@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-947856599
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the behavior from building a full root image to building an image containing only the Nix store at the root and using it as a drop-in replacement for the 9p mount. This simplifies usage and unifies the behavior.

Maybe even more interesting is that this enables more advanced tests, such as the installer tests, to also use this. Trying it out on the `installer.bcache` test took the time down from `6 mins, 36 secs` to `3 mins, 35 secs` (disk image build time included). I haven't tried it an all installer tests yet, and maybe there are good reasons not to do this, but I found it interesting nonetheless. :)
