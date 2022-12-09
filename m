From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --install-bootloader does not add an efi boot entry
Date: Fri, 09 Dec 2022 13:23:25 +0000
Message-ID: <127827.c1344306559@nixpkgs.nixlore.dev>
In-Reply-To: <127827@nixpkgs.nixlore.dev>
References: <127827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127827#issuecomment-1344306559
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh dam, been battling with this issue for ages. I moved over all partitions (including my root and boot drive) to another larger hdd, kept all the same UUIDs and took out the old drive, did a nixos rebuild etc.

Grub would boot but it'd error with "error: no such partition" and it would enter rescue mode. 

Running the `efibootmgr -v | grep -i linux` showed me no entry, so it was fixed by running `bootctl install`.
