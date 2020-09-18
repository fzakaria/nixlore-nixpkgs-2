From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Fri, 18 Sep 2020 17:03:00 +0000
Message-ID: <97444.c694979743@nixpkgs.nixlore.dev>
In-Reply-To: <97444@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#issuecomment-694979743
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midchildan I'm just tired of generating and generating again over **ALL** NPM packages used by nixpkgs **every time** having merge conflict (it's updated quite often). We have `package-lock.json` but `node2nix` ignores them and fetches all packages every time, which takes about an hour for me and (accidentally) cause ~100 package rebuild (which may be not needed or even lead to build failure)

(Also `node2nix` is poor designed and the fetching is synchronous. It takes years in a proxy environment with high latency but large bandwidth.)

Note that just when I typing this comment, there's another update on `pkgs/development/node-packages/node-packages.nix`. 
MERGE CONFLICT AGAIN :disappointed:
