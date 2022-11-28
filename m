From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 21:33:49 +0000
Message-ID: <203415.c1329788445@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#issuecomment-1329788445
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had previously experimented with bundling all the necessary tools, but using the full-fat `/nix/store` versions of the dependencies. I didn't like the idea of having to extract into `/` so I abandoned it, but using static musl binaries is an interesting idea. I guess we could bundle `kexec(8)` and `cpio(1)` (might not be necessary?) and leave only coreutils and bash as required external dependencies. I'm happy to implement that if desired, although I think kexec-tools should be readily available on most any distribution anyway (and something like a barebones Busybox setup probably won't be able to handle bashisms in the script, either; I suppose we could bundle bash too...).

> Same problem when I tried to pass authorized_keys as kernel command-line parameter. Finally, base64 encode ssh key and decode it in systemd service.

Yeah, that's an interesting idea. I worry a little about the size limit of the kernel parameters; it can be as low as 256 bytes, which a single base64-encoded RSA key (~760 bytes) would blow past by itself, although it seems like it's 2048 on the architectures we mostly care about. That would still run into issues with e.g. 3 RSA keys in an existing `authorized_keys` file.
