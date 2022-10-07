From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Fri, 07 Oct 2022 22:40:35 +0000
Message-ID: <189075.c1272139189@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1272139189
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that wouldn't work, because `isUnicode` was used in two places, one at build time and one at runtime, so doing `${locale}/bin/locale` would break cross.

So we'd want to add it to initrd here:

https://github.com/NixOS/nixpkgs/blob/79d1df0c0322943098abafaf0e428ebfce8d1170/nixos/modules/system/boot/stage-1.nix#L88
