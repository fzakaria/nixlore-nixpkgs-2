From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: use Fedora's pre-signed UEFI shim to support Secure Boot systems
Date: Sun, 23 Jan 2022 23:57:38 +0000
Message-ID: <156270.c1019596325@nixpkgs.nixlore.dev>
In-Reply-To: <156270@nixpkgs.nixlore.dev>
References: <156270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156270#issuecomment-1019596325
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora's shim is hardcoded to their very custom grub install location (they don't use grub-install so it would be an invasive change to try to accommodate their pathing).

While the EFI entry can override the shim path and the second loader path, it seems like some EFI implementations don't really support this (primarily I'm testing with HyperV and it doesn't show the unicode args in its UI, and I suspect it's just not storing/passing them).
