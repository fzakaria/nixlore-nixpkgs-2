From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Wed, 09 Feb 2022 01:44:36 +0000
Message-ID: <158613.c1033245615@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1033245615
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the same `c5n.metal` instance as above. I blew away the nix store in the ramdisk prior to running these. (Note: I had to get a copy of nixpkgs because I wasn't able to figure out how to use `nix build` with a flake when there are nested attribute sets).

It works, so I think I may have messed up by setting `openssl = null;` and conditionally updating the attribute set when the platform is Linux, but I don't know enough Nix to say that's what did it. I also made sure to do the same tests against the repo just prior to my changes, to make sure that the copy of master I was working off of didn't have the same issue before I started. ~~I'll do some further investigating later tonight!~~ I'll be looking at this over the weekend.

```console
$ curl -L --silent https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz | tar -xz
$ cd nixpkgs-master/
$ time nix build -f ./nixos/tests/hadoop/hdfs.nix --out-link hadoop-hdfs

real	1m44.698s
user	2m23.901s
sys	0m55.611s

$ time nix build -f ./nixos/tests/hadoop/yarn.nix --out-link hadoop-yarn

real	0m28.016s
user	0m41.740s
sys	0m19.863s

$ time nix build -f ./nixos/tests/hadoop/hadoop.nix --out-link hadoop

real	5m2.715s
user	7m42.968s
sys	3m52.261s
```
