From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Tue, 05 Mar 2024 16:53:02 +0000
Message-ID: <208242.c1979214495@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1979214495
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of making a PR to refactor away most uses of `with lib;` _at the first column_ (aka `rg "^with lib;"`) and replace them with
```
let 
  inherit (lib) <... uses of things from lib in the file ...>;
in <... rest of the file>
```
This lets the code stay compact (no adding `lib.` where it was short before) but clarifying where the names are coming from and avoiding the [`with`-at-top-scope antipattern](https://nix.dev/guides/best-practices#with-scopes).

PRs:
* https://github.com/NixOS/nixpkgs/pull/293829/
* https://github.com/NixOS/nixpkgs/pull/293835
* https://github.com/NixOS/nixpkgs/pull/293840
