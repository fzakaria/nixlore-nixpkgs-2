From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: Support cmdline variable from netboot.xyz
Date: Sun, 12 Dec 2021 03:36:42 +0000
Message-ID: <150360.c991829205@nixpkgs.nixlore.dev>
In-Reply-To: <150360@nixpkgs.nixlore.dev>
References: <150360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150360#issuecomment-991829205
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `${cmdline}` gets expanded by Nix, you need the the double single quotes prefix to escape it

A quick test with the repl shows me that you're correct (I find that syntax confusing all the same...):
```
nix-repl> foo = "bar"

nix-repl> ''${foo} ''${foo} ${foo}''
"bar ${foo} bar"
```
