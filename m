From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder.py fails to parse systemd version with Fedora-specific suffix
Date: Fri, 18 Aug 2023 17:17:38 +0000
Message-ID: <246195.c1684210144@nixpkgs.nixlore.dev>
In-Reply-To: <246195@nixpkgs.nixlore.dev>
References: <246195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246195#issuecomment-1684210144
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the script queries `bootctl status` and finds the first occurrence of `^\W+File:.*/EFI/(?:BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$`

If Fedora's bootloader happens to be the first that matches, this error is going to happen.

Relevant code: https://github.com/NixOS/nixpkgs/blob/2f4e3f6fa553264d3b8bcf4d3561c0134b625afa/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L260-L287
