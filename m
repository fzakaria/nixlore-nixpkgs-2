From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: init
Date: Tue, 10 Dec 2024 14:09:40 +0000
Message-ID: <259092.c2531741833@nixpkgs.nixlore.dev>
In-Reply-To: <259092@nixpkgs.nixlore.dev>
References: <259092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259092#issuecomment-2531741833
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense in general, not only limited to `stateVersion < 25.05` to:
- configure the private key as credential for `systemd-networkd.service`, e.g. `LoadCredential=wg-${name}-private-key:${privateKeyFile}`
- point `PrivateKey=` of the WireGuard `.netdev` to the credential using the `@` prefix: `PrivateKey=@wg-${name}-private-key`

This should:
- ensure the credential's permissions don't need to be manually adjusted for `systemd-networkd`'s user to be able to read it
- work independent of the stateVersion
- use the most secure "channel" for filesystem-based service credentials there currently is, since permissions can be kept to a minimum
