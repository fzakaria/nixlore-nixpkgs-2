From: "tyxieblub" <tyxieblub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plausible: add package option
Date: Tue, 18 Apr 2023 23:34:57 +0000
Message-ID: <226689.c1513912022@nixpkgs.nixlore.dev>
In-Reply-To: <226689@nixpkgs.nixlore.dev>
References: <226689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226689#issuecomment-1513912022
X-GitHub-Login: tyxieblub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about how overlays work, so I didn't consider using one. I tried to adapt your overlay configuration to my flake with the following:

```nix
let
  pkgs = nixpkgs.legacyPackages.${system}.extend (self: super: {
    inherit (import nixpkgs-unstable.legacyPackages.${system} { }) plausible;
  });
in
...
```
But I kept encountering the issue fixed by #220246, so my attempts did not actually change anything.
