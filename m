From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install vmware guest additions on aarch64
Date: Tue, 19 Mar 2024 10:26:36 +0000
Message-ID: <258983.c2006725635@nixpkgs.nixlore.dev>
In-Reply-To: <258983@nixpkgs.nixlore.dev>
References: <258983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258983#issuecomment-2006725635
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`headless` comments out some stuff that's actually not problematic at all on Aarch64, since only the ps2 mouse thing is, and ps2 is not even useful these days:

- https://github.com/NixOS/nixpkgs/blob/0c34530a34d6c45ba4eb20bdedfe72c5e04fc5a2/nixos/modules/virtualisation/vmware-guest.nix#L44-L63
- https://github.com/NixOS/nixpkgs/blob/0c34530a34d6c45ba4eb20bdedfe72c5e04fc5a2/nixos/modules/virtualisation/vmware-guest.nix#L79-L81

I'm thinking just this part should be conditioned by !Aarch64 (or maybe x86_64): https://github.com/NixOS/nixpkgs/blob/0c34530a34d6c45ba4eb20bdedfe72c5e04fc5a2/nixos/modules/virtualisation/vmware-guest.nix#L68-L77
