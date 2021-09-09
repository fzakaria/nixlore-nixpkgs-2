From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Thu, 09 Sep 2021 16:56:24 +0000
Message-ID: <136931.c916272638@nixpkgs.nixlore.dev>
In-Reply-To: <136931@nixpkgs.nixlore.dev>
References: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931#issuecomment-916272638
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your use case for this functionality?

1. keep sources in Nix Store compressed. Just like it is already done with `qtwebengine`. It is not only to save space, but more to reduce huge number of small files (`nix-optimize` woes, and `nix-collect-garbage` works 30 minutes on a nvme disk)
2. (not mentioned here, but influenced the idea on small `nar` ): nix-lustrate from initrd (NixOS's initrd has ssh server, allowing to repartition/reinstall NixOS) `nar xf` is needed there to unpack files downloaded from the cache. This is not just a crazy idea, it is in production for more than a year. unpacking `nar`s is implemented just as function in a scripting language, and absence of a native nar unpacker was frustrating even back then. the big Nix is unacceptable huge for initrd. /nix/store is just a regular directory from initrd perspective, while there is no Nix Daemon yet.
