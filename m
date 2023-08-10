From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Thu, 10 Aug 2023 12:47:37 +0000
Message-ID: <223579.c1673153123@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1673153123
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the issue is that if you have `/boot` as its own mountpoint, but it *isn't* an "Extended Boot Loader partition", then `bootctl` gets very confused? It's certainly an odd setup to have, and I believe the assumptions upstream are that `/boot` is *either* the ESP or the XBOOTLDR, and if it's the XBOOTLDR then the ESP is either `/boot/efi` or `/efi`.
