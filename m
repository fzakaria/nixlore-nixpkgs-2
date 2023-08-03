From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd: keyboard specific configuration
Date: Thu, 03 Aug 2023 14:33:43 +0000
Message-ID: <241867.c1664102279@nixpkgs.nixlore.dev>
In-Reply-To: <241867@nixpkgs.nixlore.dev>
References: <241867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241867#issuecomment-1664102279
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stopped responding to input

Hi @brynedwards, unfortunately I also have this problem from time to time when the home manager restarts many services at once. I have an easier workaround - just press `backspace+escape+enter`. The keyd docs say this command will stop keyd, but for me it restarts it and everything works like a charm.

> [Note: It is possible to render your machine unusable with a bad config file. Should you find yourself in this position, the special key sequence backspace+escape+enter should cause keyd to terminate.](https://github.com/rvaiya/keyd#quickstart)

Also try using `--update-input nixpkgs` or `nix flake update` instead of `recreate...` and you should probably run into this situation less often. I think because when you create a lock file from scratch, all services will be restarted, but with the `update` only some of them. I'm not sure though, just a guess.
