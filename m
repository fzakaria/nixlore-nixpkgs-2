From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Wed, 04 Nov 2020 16:30:55 +0000
Message-ID: <102763.c721836517@nixpkgs.nixlore.dev>
In-Reply-To: <102763@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#issuecomment-721836517
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay for the impatient: `~/.config/nixpkgs/overlays/tree-sitter.nix`

```nix
self: super:
{
  tree-sitter = super.tree-sitter.overrideAttrs (oldAttrs: {
    postInstall = "PREFIX=$out make install";
  });
}
```
