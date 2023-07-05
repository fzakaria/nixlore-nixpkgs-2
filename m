From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-swap: ensure monero-cli is available
Date: Wed, 05 Jul 2023 01:12:52 +0000
Message-ID: <241574.c1620883761@nixpkgs.nixlore.dev>
In-Reply-To: <241574@nixpkgs.nixlore.dev>
References: <241574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241574#issuecomment-1620883761
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally people prefer that you separate adding yourself as a maintainer in a new commit. The idea being that those simple commits can be ignored from analysis when something goes wrong.

Yes that's quite sensible in case the commit needs to be reverted.

> Around adding the wrap with monero cli, i have a question more really. Shouldnt this be done in a module ? My understanding was that you wouldnt really use the cli standalone, you would need to run swapd in a systemd process and that would have to have access to erigon and monero . Did i misunderstand ? Is there a way to use this without having a swapd run in the background ?

`swapd` could be run from a terminal in the foreground but that's missing the point. Even if it were run in the background, it would still expect `monero-cli` utilities to be in the environment. The host machine isn't guaranteed to be running the nodes (i.e. `--monerod-host` and `--eth-endpoint` may direct `swapd` to non-local endpoints). As it stands, if `monero-cli` is not in the environment, `swapd` will attempt to start the wallet RPC server so it can operate on a monero wallet but fail.

If I were to build this package from `master` right now (this host has no monero tooling) and test `swapd` the result is:
```
2023-07-04T20:43:10.691-0400	INFO	cmd	swapd/main.go:312starting swapd, environment: mainnet
2023-07-04T20:43:10.692-0400	FATAL	cmd	swapd/main.go:228exec: "monero-wallet-rpc": executable file not found in $PATH
```
With this PR, however, `swapd` will startup normally (until it complains about not finding nodes but that's a configuration concern, not a package problem).
