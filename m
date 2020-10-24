From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Overriding compiler causes duplicate GHCs on PATH
Date: Sat, 24 Oct 2020 17:35:56 +0000
Message-ID: <101580.c716028806@nixpkgs.nixlore.dev>
In-Reply-To: <101580@nixpkgs.nixlore.dev>
References: <101580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101580#issuecomment-716028806
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I `nix-diff` the 2 outputs of `nix-instantiate`, I also see this:

```
% nix-diff /nix/store/7jzms1m8d8z1bccdfjf1cx073a6xcsa6-dhall-1.32.0.drv /nix/store/h4b3jdqs5na8ccq20zyp15hcj8kyb0p7-dhall-1.32.0.drv
- /nix/store/7jzms1m8d8z1bccdfjf1cx073a6xcsa6-dhall-1.32.0.drv:{out}
+ /nix/store/h4b3jdqs5na8ccq20zyp15hcj8kyb0p7-dhall-1.32.0.drv:{out}
• The input named `Diff-0.4.0` differs
  - /nix/store/65sl8crlgvixcl0if8gp1gl1vfw0fi28-Diff-0.4.0.drv:{out}
  + /nix/store/bxspshdcbi9vxx0id80zkxh2hkmvfc6k-Diff-0.4.0.drv:{out}
  • The set of inputs named `ghc-8.6.5` do not match
      + /nix/store/yaxj0rwpys9iyh7z2am59z216dg89pb1-ghc-8.6.5.drv:{out}
  • The environments do not match:
```

I find it weird that I only get a `+` in here:

```
  • The set of inputs named `ghc-8.6.5` do not match
      + /nix/store/yaxj0rwpys9iyh7z2am59z216dg89pb1-ghc-8.6.5.drv:{out}
```

instead of a `-` and a `+`.
