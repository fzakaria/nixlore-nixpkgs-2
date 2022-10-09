From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.7.4 -> 2.8.0
Date: Sun, 09 Oct 2022 13:15:04 +0000
Message-ID: <195026.c1272540371@nixpkgs.nixlore.dev>
In-Reply-To: <195026@nixpkgs.nixlore.dev>
References: <195026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195026#issuecomment-1272540371
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the error now, by throttling openldap:
```diff
[illustris@desktop:~/src/nixpkgs/.worktree/master]$ git diff
diff --git a/nixos/tests/sssd-ldap.nix b/nixos/tests/sssd-ldap.nix
index 27dce6ceb98..c2a6077841c 100644
--- a/nixos/tests/sssd-ldap.nix
+++ b/nixos/tests/sssd-ldap.nix
@@ -85,6 +85,7 @@ in import ./make-test-python.nix ({pkgs, ...}: {
         ldap_default_authtok = $LDAP_BIND_PW
       '';
     };
+    systemd.services.openldap.serviceConfig.CPUQuota = "0.01%";
   };

   testScript = ''
```

The issue is probably caused by CPU load on ofborg. If OpenLDAP isn't at a point where it can respond to requests by the time the getent command runs, the test fails. It can be fixed by adding `machine.wait_for_console_text("Backend is online")` to the test. This PR can be merged. I'll open another one with the change to the test.
