From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balena-cli: 16.7.6 -> 17.0.0; Build from source
Date: Thu, 31 Aug 2023 06:56:16 +0000
Message-ID: <252281.c1700468270@nixpkgs.nixlore.dev>
In-Reply-To: <252281@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281#issuecomment-1700468270
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... First of all, you may find it easier to use, after a build fails:

```
nix log .#balena-cli | nix run nixpkgs#ansifilter | pbcopy
```

It might require enabling `experimental-features = nix-command flakes` in `~/.config/nix/nix.conf`.

And as for the error, could you check if `nix build -Lf. darwin.cctools` contains a `libtool` executable in `result/bin/`? I tried to put it in `nativeBuildInputs` now...

@ofborg build balena-cli

^ In case you won't be quick this time :)
