From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeInitrdNG: malformed squashfs images when filesize exceeds 2GB
Date: Wed, 27 Mar 2024 06:20:42 +0000
Message-ID: <203593.c2022045554@nixpkgs.nixlore.dev>
In-Reply-To: <203593@nixpkgs.nixlore.dev>
References: <203593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203593#issuecomment-2022045554
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jhvst Look at how this initrd is created: https://github.com/NixOS/nixpkgs/blob/fd2ac5b6f33ef73d6019587eb1e7982db46eab15/nixos/modules/installer/netboot/netboot.nix#L90-L99

The ordinary initrd is used in `prepend`, meaning this initrd contains two compressed initrds; one is the normal one, and then after it is one containing only the squashfs.

This means that if the initrd is being truncated during load because it is too long, only the squashfs would be affected.

So I think my explanation is still very likely correct.
