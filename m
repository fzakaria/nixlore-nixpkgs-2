From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Wed, 17 Nov 2021 19:16:02 +0000
Message-ID: <145574.c971894494@nixpkgs.nixlore.dev>
In-Reply-To: <145574@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#issuecomment-971894494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebuilt my system with this change https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules

```
  disabledModules = [ "security/pam.nix" ];
  
  imports = let
    pkgsReview = builtins.fetchTarball {
      url = "https://github.com/l0b0/nixpkgs/archive/refactor/avoid-extra-empty-lines-in-etc-pamd-files.tar.gz";
    };
  in [
    (import "${pkgsReview}/nixos/modules/security/pam.nix")
  ];
  
  security.pam.p11.enable = true;
```

and everything seems ok
