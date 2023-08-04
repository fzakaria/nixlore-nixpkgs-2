From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Clover as a boot loader
Date: Fri, 04 Aug 2023 09:42:03 +0000
Message-ID: <124132.c1665329907@nixpkgs.nixlore.dev>
In-Reply-To: <124132@nixpkgs.nixlore.dev>
References: <124132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124132#issuecomment-1665329907
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also supports adding missing UEFI functionality like booting from NVMe SSDs when motherboard’s firmware does not support that—I’ve actually set that up in a kinda non-reproducible manner on my friend’s PC for dual booting Windows and Fedora using the default config from Clover’s live CD ISO.

In _theory_, you shouldn't need Clover for this if your motherboard is using UEFI, as dynamic driver loading from EFI system partitions is standard UEFI functionality. `efibootmgr` can manipulate the `DriverXXXX` and `DriverOrder` variables needed to tell your UEFI to do this, using the `--driver/-r` flag.

In practice: I don't know if UEFI implementations in the wild adhere to that part of the specification. I hope they do.
