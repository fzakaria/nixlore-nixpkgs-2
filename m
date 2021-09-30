From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix doesn't use .npmrc settings
Date: Thu, 30 Sep 2021 00:07:38 +0000
Message-ID: <139227.c930635645@nixpkgs.nixlore.dev>
In-Reply-To: <139227@nixpkgs.nixlore.dev>
References: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227#issuecomment-930635645
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I read a little bit more about this issue in general. @DavHau I don't think the answer is "avoid fetching that requires authentication" because that basically rules out any business use, and we can't expect all dependencies to be free all the time. @happysalada It looks like `builtins.fetchurl` actually supports a `.netrc` file where you can specify secrets ([link](https://nixos.wiki/wiki/Enterprise))! This seems like an easy solution for me, the only catch right now is that yarn2nix uses `pkgs.fetchurl` instead of `builtins.fetchurl`. The only practical difference for this tool seems to be that it generates `sha1` hashes (which are no longer supported) instead of `sha256`. It appears to me if yarn2nix generated `yarn.nix` files with `sha256` or `sha512` (which yarn generates!) hashes that use `builtins.fetchurl`, there's at least a system-level solution in netrc.

Edit: [related issue](https://github.com/svanderburg/node2nix/issues/151#issuecomment-519003952)
Edit: [other related issue](https://github.com/NixOS/nixpkgs/issues/41000)
