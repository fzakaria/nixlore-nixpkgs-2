From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Mon, 11 Jan 2021 08:18:08 +0000
Message-ID: <108948.c757695206@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#issuecomment-757695206
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Jan 10, 2021 at 03:26:28PM -0800, bb2020 wrote:
> > Only luksroot had allowDiscards, not the general 'encrypted-devices.nix'. I didn't know I could override options for swap that way either. Does that work? Maybe it should say 'swap0'?
> Is it a good idea to mount `swap` with `discard`? It may stall disk operations. I would prefer mounting `/` with `discard` and running periodic `fstrim` on swap area.

The manpage (swapon) says that the TRIM runs asynchronously, so maybe they
will not stall. In any case, I could add discard options (once, pages,
both), if you want.

-- 
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/
