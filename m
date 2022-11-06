From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 06 Nov 2022 13:47:25 +0000
Message-ID: <192285.c1304805378@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1304805378
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Akkoma may not unlink its listening socket by itself. Removing it during service shutdown helps:

```diff
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 9bf3ebaecf2..0d90cc37387 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -919,6 +919,9 @@ in {
         ExecStart = "${envWrapper}/bin/akkoma-env pleroma start";
         ExecStartPost = socketScript;
         ExecStop = "${envWrapper}/bin/akkoma-env pleroma stop";
+        ExecStopPost = if isAbsolutePath web.http.ip
+          then "${pkgs.coreutils}/bin/rm -f '${web.http.ip}'"
+          else null;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
 
         ProtectProc = "noaccess";
```
