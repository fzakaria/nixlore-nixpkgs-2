From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Sat, 30 Jan 2021 19:08:47 +0000
Message-ID: <108204.c770265640@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-770265640
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this with gimp and the wrapping is circular

I can't reproduce this on stable:

```console
$ head $(which gimp)
#! /nix/store/a3fc4zqaiak11jks9zd579mz5v0li8bg-bash-4.4-p23/bin/bash -e
exec /run/wrappers/bin/firejail "/nix/store/4a0d7inzfq8vc09lqbmp5px9n6czvs7y-gimp-2.10.20/bin/gimp-2.10" "$@"
```

Any chance you have gimp firejailed elsewhere such as in wrappedBinaries or an override?
