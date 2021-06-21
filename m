From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Mon, 21 Jun 2021 04:48:42 +0000
Message-ID: <127382.c864724110@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#issuecomment-864724110
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse The socket path is currently hard-coded in the upstream Netdata project. So while it's might not be supposed to be in `/tmp` from a FHS standpoint, it's definitely supposed to be there when talking about Netdata.
> 
> https://github.com/netdata/netdata/blob/d2030d0241ec30a372c84656ff6a7bc3fe0c9e81/daemon/commands.h#L9

This is actually dangerous. `/tmp` is world-writable. An attacker could put a symlink in this location and override an unrelated file.
I will report this upstream. I would feel more comfortable if we would put this into `/run`.
