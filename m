From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Custom getty systemd unit is generated with errors on unstable
Date: Sat, 04 Jun 2022 17:39:45 +0000
Message-ID: <140304.c1146657089@nixpkgs.nixlore.dev>
In-Reply-To: <140304@nixpkgs.nixlore.dev>
References: <140304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140304#issuecomment-1146657089
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did give this a try. But no matter how I would create a new "autovt@ttyN" unit, the upstream's "autovt@" would enter and take precedence as a "Drop-In". @Jethril answer works because it enters a special case [creating an `override.conf`](https://github.com/NixOS/nixpkgs/blob/eb9dbece5a294c1968930d6a108bace3372f6ed2/nixos/lib/systemd-lib.nix#L202) to the upstream's "autovt@".

Maybe someone in @NixOS/systemd will know better how to handle this.
