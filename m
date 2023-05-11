From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Thu, 11 May 2023 14:34:32 +0000
Message-ID: <231096.r1422759625@nixpkgs.nixlore.dev>
In-Reply-To: <231096@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#pullrequestreview-1422759625
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The fail in https://logs.ofborg.org/?key=nixos/nixpkgs.231096&attempt_id=5862bf17-ca09-48ef-976e-687fac21567d is, again, unrelated.
Just a fairly old race condition. (Odds are against us today :sweat_smile:)

```patch
diff --git a/nixos/tests/vector.nix b/nixos/tests/vector.nix
index 9309f6a14dd..a55eb4e012c 100644
--- a/nixos/tests/vector.nix
+++ b/nixos/tests/vector.nix
@@ -31,7 +31,7 @@ with pkgs.lib;
     # ensure vector is forwarding the messages appropriately
     testScript = ''
       machine.wait_for_unit("vector.service")
-      machine.succeed("test -f /var/lib/vector/logs.log")
+      machine.wait_for_file("/var/lib/vector/logs.log")
     '';
   };
 }
```

Fixes it.

Up to @kai-tub if they want to add another commit titled `nixosTests.vector: fix race condition` :)

Not blocking.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
