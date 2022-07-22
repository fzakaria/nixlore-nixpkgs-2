From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Fri, 22 Jul 2022 14:23:11 +0000
Message-ID: <155706.c1192627759@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1192627759
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run into the same issue:

```
$ echo ${BASH_VERSION}
4.2.46(2)-release
$ nix-shell -p nix-info
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/ym0rxxcd2kjcfbazpv7kqyk2mjfmihna-nix-info
copying path '/nix/store/ym0rxxcd2kjcfbazpv7kqyk2mjfmihna-nix-info' from 'https://cache.nixos.org'...
/nix/store/523zlfzypzcr969p058i6lcgfmg889d5-stdenv-linux/setup: line 14: shopt: inherit_errexit: invalid shell option name
/tmp/nix-shell-4449-0/rc: line 1: rm: No such file or directory
```

I can't update bash. Is there anything else I can do?
