From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Sun, 16 Aug 2020 11:34:21 +0000
Message-ID: <95425.c674515444@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-674515444
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rski for sharing this. I think it is indeed an issue with mixing multiple versions of nixpkgs.

I can list all files linked to this specific version using this command (ugh)

```bash
sudo find /nix/store -executable -type f > nix_executables.txt | xargs ldd | perl -p -e 's/^(\s+)/\1- /g' tmp.txt | perl -p -e 's/^(.+):$/- "\1":/g' | perl -p -e 's/^\s+- (.+)$/  - "\1"/g' | yaml2json | jq '.[] | select(.[]|any(test("xg6ilb9g9zhi2zg1dpi4zcp288rhnvns"))) | keys' nix_executables_ldd.json | jq -s 'flatten'
```

but there are a lot of them.
I've tried running a few as well, and it seems to run fine.

Also, if I try

```bash
nix-store --query --tree /nix/store/kwnwns1ws07njprba8pxspal1ypmi7s6-haskell-language-server-0.2.2.0 | grep xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30
```

nothing appears, so it is not HLS per se that breaks.

Maybe it has to do with the fact that HLS is linked against another glibc version (2.30) while it calls one of the exe/lib that is against 2.31?..

I'm a bit lost, but definitly something about multiple nixpkgs
