From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: pass specialArgs to modules
Date: Tue, 11 May 2021 13:43:13 +0000
Message-ID: <121870.c838499193@nixpkgs.nixlore.dev>
In-Reply-To: <121870@nixpkgs.nixlore.dev>
References: <121870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121870#issuecomment-838499193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: This broke my nixops configuration

```
nixops deploy -d server --check --include server
error: anonymous function at .../configuration.nix:1:1 called with unexpected argument 'specialArgs'

       at nixpkgs/lib/modules.nix:312:8:

          311|       # works.
          312|     in f (args // extraArgs)
             |        ^
          313|   else
(use '--show-trace' to show detailed location information)
error: evaluation of the deployment specification failed
make: *** [Makefile:34: sodium] Error 1
```
