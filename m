From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Wed, 22 Mar 2023 18:06:36 +0000
Message-ID: <209375.c1480033889@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#issuecomment-1480033889
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's non-trivial to use an attribute-set based `difference` if you have a list of paths and only need `commonPrefix`:

```nix
(difference (listToAttrs (imap0 (index: path: nameValuePair (toString index) path) list))).commonPrefix
```
