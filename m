From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teams-for-linux using EOL version of electron (v21)
Date: Mon, 17 Apr 2023 01:07:35 +0000
Message-ID: <226562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226562
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

teams-for-linux will not build as electron version 21 is now tagged as EOL.

I have bumped it to version 24, seems quite stable so far.

Perhaps all packages using electron 21 will need a review.

```
 packages.${system}.teams-for-linux = let
        inherit (pkgs.callPackage "${nixpkgs}/pkgs/development/tools/electron/binary" { })
          electron_24-bin;
        in pkgs.callPackage
          "${nixpkgs}/pkgs/applications/networking/instant-messengers/teams-for-linux" {
            electron = electron_24-bin;
          };

 overlay = final: prev: {
      teams-for-linux = self.packages.${system}.teams-for-linux;
 };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226562
