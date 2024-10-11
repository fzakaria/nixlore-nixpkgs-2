From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: split zycore into separate derivation
Date: Fri, 11 Oct 2024 15:06:27 +0000
Message-ID: <211791.c2407610004@nixpkgs.nixlore.dev>
In-Reply-To: <211791@nixpkgs.nixlore.dev>
References: <211791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211791#issuecomment-2407610004
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm. I think zycore may have to be listed in the Zydis derivation as a propagated build input. It'd be better if you could create a separate issue though, otherwise it will probably get lost. Not sure when I'll find time to look into this.

Edit: can you try whether adding the Zydis dependency with `(pkgs.zydis.overrideAttrs (_: _: { propagatedBuildInputs = [pkgs.zydis.zycore]; }))` resolves the issue?
