From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't assert for hardened malloc, use scudo instead
Date: Mon, 31 Jan 2022 20:05:38 +0000
Message-ID: <157430.c1026159919@nixpkgs.nixlore.dev>
In-Reply-To: <157430@nixpkgs.nixlore.dev>
References: <157430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157430#issuecomment-1026159919
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could achieve the same thing localized to dhcpcd by bind mounting an empty file over `/etc/ld-nix.so.preload`. for now that's probably safe for now since only the allocator selection uses this file, but out-of-tree users may add their own libraries here as well. feels like a pretty big hammer to disable all of them, and adding *multiple* preload paths isn't something we feel at all confident doing :/
