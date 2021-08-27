From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Fri, 27 Aug 2021 20:10:17 +0000
Message-ID: <135711.c907449370@nixpkgs.nixlore.dev>
In-Reply-To: <135711@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711#issuecomment-907449370
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, `nix-shell` does work just fine if you want to hack on Bluespec locally. This will greatly increase your turnaround time:
```
$ cd $HOME/src/bsc
$ nix-shell '<nixpkgs>' -A bluespec
[nix-shell:~/src/bsc]$ patchPhase && eval "$preBuild"
[nix-shell:~/src/bsc]$ buildPhase # do this as needed
```
You'll need to be careful of the modified files from `patchPhase`, but otherwise this should let you iterate much faster. Then you could generate `.patch` files for usage in `default.nix`, for example. This is how I often do it.
