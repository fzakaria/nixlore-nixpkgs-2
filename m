From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 10 Feb 2022 04:59:36 +0000
Message-ID: <158613.c1034494768@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1034494768
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the latest, I was able to build the tests successfully on `aarch64` and on `x86_64`.

Here it is on `aarch64`:

```console
$ time nix build github:/connorbaker/nixpkgs/master#nixosTests.{hadoop,hadoop-yarn,hadoop-hdfs} --store ~/ramdisk

real	5m49.831s
user	8m3.129s
sys	4m53.577s
```

and on `x86_64` I got:

```
real	4m51.494s
user	8m24.644s
sys	4m47.754s
```


While debugging, I found that some of the problems I was having were a result of specifying `store` in `~/.config/nix/nix.conf` (or, at the least, they went away when I specified `store` as a command-line argument).

After modifying `store` in `~/.config/nix/nix.conf`, is there anything I need to do to make the changes take effect?
