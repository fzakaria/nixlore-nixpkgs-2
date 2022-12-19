From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] POC: devShell interface
Date: Mon, 19 Dec 2022 20:21:30 +0000
Message-ID: <206728.c1358248846@nixpkgs.nixlore.dev>
In-Reply-To: <206728@nixpkgs.nixlore.dev>
References: <206728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206728#issuecomment-1358248846
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkg.devShells.default` instead of the so far proposed `pkg.devShell`

This seems more than needed. If a package is complicated enough to warrant multiple shells, that probably means that it consists of components. Presumably those could be built separately and be represented by different attributes; siblings of the package, or attributes on the package (like `passthru`). Selecting those components' shells is then a matter of selecting attributes.
```bash
# default shell
nix develop .#mypkg

# component-specific shell
nix develop .#mypkg.frontend
```
The `nix develop` logic can resolve the shell relative to the installable's attribute path.

So this is already a solution without having to make the package <-> nix interface more complicated.
