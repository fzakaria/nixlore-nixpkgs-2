From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/smokeping: drop dangling fping6 suid swapper
Date: Mon, 20 Sep 2021 06:59:19 +0000
Message-ID: <138609.patch.900035099415@nixpkgs.nixlore.dev>
In-Reply-To: <138609@nixpkgs.nixlore.dev>
References: <138609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138609/commits/90003509941585339e9a1786446a36a0ce3fc149
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After recent change `services.smokeping.enable = true;` system
started failing the build as:

```
nixpkgs-master $ nix build --no-link -f nixos system --keep-going
...
Checking that Nix store paths of all wrapped programs exist... FAIL
The path /nix/store/kr2sr80g9ny74im6m6dyh9v44hnzm261-fping-5.0/bin/fping6 does not exist!
Please, check the value of `security.wrappers."fping6".source`.
```

`fping` does not provide `fping6` binary for a while. Let's just remove it.

Closes: https://github.com/NixOS/nixpkgs/issues/138581
---
 nixos/modules/services/networking/smokeping.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
index 12d7ffe86758..0f123fd18776 100644
--- a/nixos/modules/services/networking/smokeping.nix
+++ b/nixos/modules/services/networking/smokeping.nix
@@ -284,12 +284,6 @@ in
           group = "root";
           source = "${pkgs.fping}/bin/fping";
         };
-      fping6 =
-        { setuid = true;
-          owner = "root";
-          group = "root";
-          source = "${pkgs.fping}/bin/fping6";
-        };
     };
     environment.systemPackages = [ pkgs.fping ];
     users.users.${cfg.user} = {
