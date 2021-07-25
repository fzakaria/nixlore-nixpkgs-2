From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Sun, 25 Jul 2021 09:29:34 +0000
Message-ID: <131255.c886173537@nixpkgs.nixlore.dev>
In-Reply-To: <131255@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#issuecomment-886173537
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm doing it wrong but the executable does not seem to work properly:
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-131255]$ nitter
> io.nim(849)              readFile
> Error: unhandled exception: cannot open: public/md/about.md [IOError]
> 
> [nix-shell:~/.cache/nixpkgs-review/pr-131255]$ nitter --help
> io.nim(849)              readFile
> Error: unhandled exception: cannot open: public/md/about.md [IOError]
> ```

Nitter needs to be run in a folder that contains `public` folder (found in the derivation output) and [nitter.conf](https://github.com/zedeus/nitter/blob/master/nitter.conf). I have no idea on how to do that cleanly. Should I symlink everything in `/var/lib/nitter` then run nitter inside this folder?
