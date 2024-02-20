From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.{shiny, rsconnect_*}: init
Date: Tue, 20 Feb 2024 08:55:21 +0000
Message-ID: <231189.r1889751692@nixpkgs.nixlore.dev>
In-Reply-To: <231189@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189#pullrequestreview-1889751692
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231189 --eval local` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.rsconnect-jupyter
- python311Packages.rsconnect-jupyter.dist

  12 packages built:

- python311Packages.contextvars
- python311Packages.contextvars.dist
- python311Packages.htmltools
- python311Packages.htmltools.dist
- python311Packages.rsconnect-python
- python311Packages.rsconnect-python.dist
- python311Packages.shiny
- python311Packages.shiny.dist
- python311Packages.shinywidgets
- python311Packages.shinywidgets.dist
- python312Packages.contextvars
- python312Packages.contextvars.dist
```
rsconnect-jupyter> E   ModuleNotFoundError: No module named 'notebook.base'
```
---

There are some systemic issues i only comment on once, please apply the changes to all the added packages.

Please also clean up the git commit history, notably:

* `contextvars` and `shiny` are added in the same commit
* the final commit silently bumps two deps
