From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 11:05:41 +0000
Message-ID: <120440.c830613808@nixpkgs.nixlore.dev>
In-Reply-To: <120440@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#issuecomment-830613808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I applied some more hardening options to the systemd unit. Maybe @mweinelt who's been doing that a lot lately wants to have a look?

I usually add systemd-analyze to the nixos test, so I can revisit the results quickly.

```diff
diff --git a/nixos/tests/radicale3.nix b/nixos/tests/radicale3.nix
index cda43b6c06c..0fedaeea705 100644
--- a/nixos/tests/radicale3.nix
+++ b/nixos/tests/radicale3.nix
@@ -74,5 +74,7 @@ in {
 
     with subtest("Test web interface"):
         machine.succeed("curl --fail http://${user}:${password}@localhost:${port}/.web/")
+
+    machine.log(machine.succeed("systemd-analyze security radicale.service"))
   '';
 })
```

Other than that hardening means you better know what interfaces radicale needs, which I do not.


```
✗ PrivateNetwork=                    Service has access to the host's …      0.5
✗ RestrictAddressFamilies=~AF_(INET… Service may allocate Internet soc…      0.3
✗ DeviceAllow=                       Service has a device ACL with som…      0.1
✗ IPAddressDeny=                     Service does not define an IP add…      0.2
✗ ProtectProc=                       Service has full access to proces…      0.2
✗ SystemCallFilter=~@privileged      System call allow list defined fo…      0.2
✗ RootDirectory=/RootImage=          Service runs within the host's ro…      0.1
✗ UMask=                             Files created by service are grou…      0.1
✗ ProcSubset=                        Service has full access to non-pr…      0.1

→ Overall exposure level for radicale.service: 1.4 OK :-)
```

Can't lock down network things further, but `DevicePolicy=strict` might make sense. Other than that `UMask` and the procfs stuff looks easy.
