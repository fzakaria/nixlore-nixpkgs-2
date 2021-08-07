From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkgs.vector doesn't build on master nor release 21.05
Date: Sat, 07 Aug 2021 17:45:54 +0000
Message-ID: <132976.c894684506@nixpkgs.nixlore.dev>
In-Reply-To: <132976@nixpkgs.nixlore.dev>
References: <132976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132976#issuecomment-894684506
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest way to fake an update for the purposes of rebuilding is to just add a single newline somewhere in `postPatch` or something, which will allow you to trigger a full rebuild via `nix-build -A vector` quite easily.

Anyway, I do not have remotely the same configuration line as you (split into newlines for readability):

```
> git rev-parse HEAD
ceb245203b89df2594ae14aecfa4c3386d59ac96
> nix-build -A vector
...
++ env CC_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc
CXX_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/c++
CC_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc
CXX_x86_64-unknown-linux-gnu=/nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/c++
cargo build -j 32 --target x86_64-unknown-linux-gnu --frozen --release --no-default-features
--features sinks,sources,transforms,rdkafka-plain,rdkafka/dynamic_linking,unix
```

What I suspect is happening is that you have an overlay or a package override being applied transparently, that might be overriding the `features` parameter. Are you on NixOS? Do you have anything customized e.g. in `~/.config/nixpkgs/overlays/`?

I'll also note that the Hydra build [looks clean as well](https://hydra.nixos.org/job/nixpkgs/trunk/vector.x86_64-linux) as of very recently.
