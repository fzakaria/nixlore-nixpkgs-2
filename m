From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Mon, 09 Nov 2020 03:12:12 +0000
Message-ID: <102962.c723728820@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-723728820
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the detailed issue, I think your hypothesis is spot on! Indeed `sbin/ -> bin/` symlink in `sudo` ends up as `/sbin/ -> /bin/` symlink in the container root.

I think the main issue is `symlinkJoin`'s behaviour of overwriting `sbin/`. This can be summarized with below code:

```nix
let
pkgs = import ../github.com/nixos/nixpkgs {};

d1 = pkgs.runCommand "d1" {} ''
  mkdir $out
  (cd $out; ln -sT bin/ sbin)

  mkdir $out/bin
  touch $out/bin/d1
'';

d2 = pkgs.runCommand "d1" {} ''
  mkdir -p $out/sbin
  touch $out/sbin/d2
'';
in pkgs.symlinkJoin {
  name = "symlinkJoin";
  paths = [ d1 d2 ];
}
```

With above file, `d2` is lost:

```
$ tree $(nix-build default.nix)     
/nix/store/7by4x39bvfw71mkkqgqhr9200q0493mm-symlinkJoin
├── bin
│   └── d1 -> /nix/store/jsga8cm7wmawj08gb5z30512n5xqml15-d1/bin/d1
└── sbin -> bin/

2 directories, 1 file
```

There are also a few minor points that I think they are worth investigating (if anyone knows an answer, please do comment):

1. Docker's default `$PATH` is `/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin`; since we don't explicitly specify it. We should probably overwrite it to something like only `/bin:/sbin`.
2. Why does `sudo` create a `sbin/ -> bin/` symlink. I did not see a reference in the nix derivation, so maybe that is an artifact of `sudo`'s build scripts that we can do without.
3. Why does `postgres` get confused when accessed from `/sbin/postgres`. I haven't tried this, but still, as you said, worth looking.

I will spend some time on the main `symlinkJoin` issue later on.
