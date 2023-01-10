From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help with `rstudioWrapper` and `sf`
Date: Tue, 10 Jan 2023 16:55:08 +0000
Message-ID: <208070.c1377564783@nixpkgs.nixlore.dev>
In-Reply-To: <208070@nixpkgs.nixlore.dev>
References: <208070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208070#issuecomment-1377564783
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this improves things, but you might try `nix-channel --update` to see if the that helps. 

And/or try a stable version of nixpkgs if you're not using that already. You can replace the import statement at the top with something like:
```
with (import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/06278c77b5d162e62df170fec307e83f1812d94b.tar.gz") {});
```
which should use the latest stable 22.11 channel (at the time of this post based on https://status.nixos.org/).
