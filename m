From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woodpecker-cli: fails to find certs
Date: Tue, 02 Aug 2022 21:13:26 +0000
Message-ID: <184875.c1203219882@nixpkgs.nixlore.dev>
In-Reply-To: <184875@nixpkgs.nixlore.dev>
References: <184875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184875#issuecomment-1203219882
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: NixOS sets up the locations for the certificate bundle [by default](https://github.com/NixOS/nixpkgs/blob/64b54e365330b281fbb89a7d480da5e843e68bf4/nixos/modules/security/ca.nix), so something weird is definitely going on here. ([These are the paths that Go looks in](https://cs.opensource.google/go/go/+/refs/tags/go1.19:src/crypto/x509/root_linux.go;drc=fd4b391849dcd3ac0e90d3a86b0ee7df00b9b269).) Can you strace it, to see if it's even trying to load the file?
