From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 14 Jun 2021 15:58:09 +0000
Message-ID: <115419.c860799319@nixpkgs.nixlore.dev>
In-Reply-To: <115419@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#issuecomment-860799319
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on master and on nixos-21.05 and it works. Although this causes `pkgs.autogen` to fail to build because it requires guile 2, but since this PR preserves the 2.x version we could just [pass it to autogen like guix does]( https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/autogen.scm#n34), this overlay worked for me:

```nix
self: super:
{
  autogen = super.autogen.overrideAttrs (old: old // {
    buildInputs = super.lib.lists.remove super.guile old.buildInputs ++ [super.guile_2_0];
  });
}
```
