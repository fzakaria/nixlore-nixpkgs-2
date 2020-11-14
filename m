From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package "vistafonts" fails sha1 check
Date: Sat, 14 Nov 2020 00:36:57 +0000
Message-ID: <102450.c727100586@nixpkgs.nixlore.dev>
In-Reply-To: <102450@nixpkgs.nixlore.dev>
References: <102450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102450#issuecomment-727100586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/commit/999e24d2472213a76e549beb9a823fe380b70483.

@omasanori You cannot use `nix-prefetch-url` since `fetchzip` builds a fixed output derivation and the hash is the checksun of the produced directory tree, not the downloaded file.
