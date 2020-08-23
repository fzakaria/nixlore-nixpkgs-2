From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Sun, 23 Aug 2020 01:57:41 +0000
Message-ID: <96042.c678718877@nixpkgs.nixlore.dev>
In-Reply-To: <96042@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#issuecomment-678718877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: While the warning mentioned that `loaOf` is deprecated, it only triggered when a list was assigned to it. So naturally the next step is to only remove support for assigning lists, and add a warning for loaOf being used itself. So something like this:
```nix
{
  loaOf = lib.warn "loaOf is deprecated blabla..." attrsOf;
}
```
