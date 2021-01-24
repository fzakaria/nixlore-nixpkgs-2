From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite-shell: rename to gnomeExtensions.unite
Date: Sun, 24 Jan 2021 22:51:37 +0000
Message-ID: <109880.c766453736@nixpkgs.nixlore.dev>
In-Reply-To: <109880@nixpkgs.nixlore.dev>
References: <109880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109880#issuecomment-766453736
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yea, the intention was correct, but the implementation needs to change:
```
  # Make sure that we are not shadowing something from
  # all-packages.nix.
  checkInPkgs = n: alias: if builtins.hasAttr n super
                          then throw "Alias ${n} is still in all-packages.nix"
                          else alias;
```
