From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Sat, 18 Sep 2021 16:24:19 +0000
Message-ID: <137066.c922335563@nixpkgs.nixlore.dev>
In-Reply-To: <137066@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#issuecomment-922335563
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghcjs is quite big and 2.9GB over the output limit on Hydra at the moment, so we can't provide binary cache for it.

Any ideas how we can cut this down? Building the libraries separately and individually could be a solution, but not sure if it is even possible.

```
> du --max-depth 2 -h /nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/
57M	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/bin
20M	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/lib/ghcjs-8.10.7
3.8G	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/lib/js-ghcjs-ghcjs-8.10.7-ghc8_10_7
3.8G	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/lib
112K	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/share/doc
112K	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/share
3.9G	/nix/store/jnlca2nvk61mxr6x0pgqchfnrfnzwsjd-ghcjs-8.10.7/
```
