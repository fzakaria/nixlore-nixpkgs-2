From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Sun, 10 Jan 2021 23:26:16 +0000
Message-ID: <108948.c757562867@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#issuecomment-757562867
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only luksroot had allowDiscards, not the general 'encrypted-devices.nix'. I didn't know I could override options for swap that way either. Does that work? Maybe it should say 'swap0'?

You should change the names according to your partition naming. I haven't tested it, but it should work. `fsType = "swap"` attribute should be valid for `fileSystems` option.

Is it a good idea to mount `swap` with `discard`? It may stall disk operations. I would prefer mounting `/` with `discard` and running periodic `fstrim` on swap area.
