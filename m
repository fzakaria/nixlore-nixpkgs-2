From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.7.4 -> 2.8.0
Date: Sun, 09 Oct 2022 11:25:43 +0000
Message-ID: <195026.c1272520788@nixpkgs.nixlore.dev>
In-Reply-To: <195026@nixpkgs.nixlore.dev>
References: <195026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195026#issuecomment-1272520788
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it's failing on ofborg x86_64. Works on my machine.
```
[illustris@desktop:~/src/nixpkgs/.worktree/master]$ git rev-parse HEAD
7338069be813d94aec2d09eba6df7bb681bfd5f9
[illustris@desktop:~/src/nixpkgs/.worktree/master]$ git diff
diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index 462151ff64f..ef92739ec27 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "sssd";
-  version = "2.7.4";
+  version = "2.8.0";

   src = fetchFromGitHub {
     owner = "SSSD";
     repo = pname;
     rev = version;
-    sha256 = "sha256-tPrximWUeG3wcuZZNo8l4QqC9ZwcZupIBZGF7bm7hqQ=";
+    sha256 = "sha256-i2RRvIFQLuFw9Q3pLOgomvCH9j8h3JAailoIww1dnLs=";
   };

   postPatch = ''
[illustris@desktop:~/src/nixpkgs/.worktree/master]$ nix log .#nixosTests.sssd-ldap | tail
warning: Git tree '/home/illustris/src/nixpkgs/.worktree/master' is dirty
machine # [    8.798436] slapd[909]: conn=1000 op=3 SRCH attr=objectClass uid userPassword uidNumber gidNumber gecos homeDirectory loginShell krbPrincipalName cn modifyTimestamp modifyTimestamp shadowLastChange shadowMin shadowMax shadowWarning shadowInactive shadowExpire
shadowFlag krbLastPwdChange krbPasswordExpiration pwdAttribute authorizedService accountExpires userAccountControl nsAccountLock host rhost loginDisabled loginExpirationTime loginAllowedTimeMap sshPublicKey userCertificate;binary mail
machine # [    8.802210] slapd[909]: conn=1000 op=3 SEARCH RESULT tag=101 err=0 qtime=0.000012 etime=0.000187 nentries=1 text=
(finished: must succeed: getent passwd alice, in 0.04 seconds)
(finished: run the VM test script, in 9.24 seconds)
test script finished in 9.29s
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin/python3.10)
(finished: cleanup, in 0.04 seconds)
kill vlan (pid 7)
```

From the ofborg logs, it looks like it might be a race condition in the test
```
machine: waiting for unit sssd.service
(finished: waiting for unit sssd.service, in 0.05 seconds)
machine: must succeed: getent passwd alice
machine # [    9.320404] sssd_be[902]: sssd.dataprovider.getAccountInfo: Error [1432158212]: SSSD is offline
machine # [    9.321507] sssd_nss[910]: CR #0: Could not get account info [1432158212]: SSSD is offline
```

I'll investigate further. Meanwhile, @viraptor or anyone else, can you please try building the ssd-ldap test yourself?
