From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-curses doesn't provide `pinentry-curses` in PATH, when installed with nix-env
Date: Wed, 19 Aug 2020 20:19:42 +0000
Message-ID: <95777.c676648878@nixpkgs.nixlore.dev>
In-Reply-To: <95777@nixpkgs.nixlore.dev>
References: <95777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95777#issuecomment-676648878
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can take look at #92084 , the "pinentry flavors" make it awkward to do a switch on which one you configured.

but the `pinentry-curses` package does contain both versions of the executable, on unstable and release channels:
```
$ nix-build -A pinentry.curses
... 
/nix/store/dg815gv4rl62bc0b66ghvddp8vqxvn30-pinentry-1.1.0-curses
$ ls ./result-curses/bin/
pinentry  pinentry-curses
```
