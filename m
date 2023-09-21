From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 16:37:21 +0000
Message-ID: <255086.c1729928687@nixpkgs.nixlore.dev>
In-Reply-To: <255086@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#issuecomment-1729928687
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you go about overriding an existing package from systemPackages now? They don't have names that you can use to reference to them.

Depends how they are being added. If I'm adding to the list directly myself:
```nix
environment.systemPackages = [
  (pkgs._7zz.override {enableUnfree = true;})
];
```

If I'm using a module, then I hope that the module exposes a `.package` option where I can set such an overridden package.

Maybe we are talking about different things?
