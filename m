From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: switch to python3
Date: Sat, 23 Apr 2022 13:17:38 +0000
Message-ID: <169684.c1107470733@nixpkgs.nixlore.dev>
In-Reply-To: <169684@nixpkgs.nixlore.dev>
References: <169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1107470733
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Hydra try to build x86_64-darwin packages on aarch64-darwin? This PR builds for me on an actual x86_64-darwin machine (see below), but it fails when building for x86_64-darwin on my aarch64-darwin MBP.

Interestingly, `erlang` is listed under `buildInputs`, but it appears to be pulling in the aarch64-darwin version even when I specify `--system x86_64-darwin`.  The path to erl is:
* `/nix/store/nvngkn9yj4gx1b5jxfallzrxk2vi7l21-erlang-24.2/bin/erl`, which wraps
* `/nix/store/nvngkn9yj4gx1b5jxfallzrxk2vi7l21-erlang-24.2/lib/erlang/bin/.erl-wrapped`, which wraps
* `/nix/store/nvngkn9yj4gx1b5jxfallzrxk2vi7l21-erlang-24.2/lib/erlang/erts-12.2/bin/erlexec`.

```
$ file /nix/store/nvngkn9yj4gx1b5jxfallzrxk2vi7l21-erlang-24.2/lib/erlang/erts-12.2/bin/erlexec
/nix/store/nvngkn9yj4gx1b5jxfallzrxk2vi7l21-erlang-24.2/lib/erlang/erts-12.2/bin/erlexec: Mach-O 64-bit executable arm64
```

That doesn’t seem right, but I’m not familiar with erlang or how it handles cross-compilation (for x86_64-darwin from aarch64-darwin). However, my expectation is it would use the x86_64-darwin erlang rather than the aarch64 one. (Update: See below. Re-read the [manual][1]. Seems like erlang should be in `depsBuildBuild`?)

[1]: https://nixos.org/manual/nixpkgs/stable/#variables-specifying-dependencies
