From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Sat, 03 Feb 2024 20:12:43 +0000
Message-ID: <254813.c1925444736@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1925444736
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wahjava I tried to reproduce this error (using nix-sops instead of agenix), but was unable to. Feel free to send a minimal system configuration (ideally a NixOS test) that reproduces the error. You can check my attempt here: https://github.com/ngi-nix/ngipkgs/tree/e0d6dcf1ccaa8a5e48b2ef7041bcb0b6b8164832/tests/rosenpass. Note that the test that is provided in this PR uses systemd credentials, and the error in your case seems to be connected to setting up credentials, which is outside of the responsibility of the module.
> 
> One line struck me in particular:
> 
> > `Oct 22 23:31:25 hostname (sd-mkdcre[679814]: Failed to write credential 'pqpk': No space left on device`

@lorenzleutgeb I am able to create a [minimal reproduction case](https://github.com/systemd/systemd/pull/24734#issuecomment-1925440546), the problem being public key being 512K, which due to `ExecStartPre` present in the `rosenpass.service` gets written to `$CREDENTIALS_DIRECTORY` twice (once per Exec* entry). I think it's better to just move `ExecStartPre` script to `ExecStart` so as to avoid this.

I'm happy to file a PR, if you like.

Thanks!
