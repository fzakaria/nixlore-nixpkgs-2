From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.1 -> 2.0.2
Date: Tue, 02 Feb 2021 15:31:33 +0000
Message-ID: <111648.c771717918@nixpkgs.nixlore.dev>
In-Reply-To: <111648@nixpkgs.nixlore.dev>
References: <111648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111648#issuecomment-771717918
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good!  Thank you for pointing out these PRs.  Regarding the test failure, it seems the offender is 648a6c4348f19c5c50bbff20ed683f783194574b, in particular the hunk
```diff
@@ -506,8 +508,8 @@ in
             environment.ZFS_FORCE = optionalString cfgZfs.forceImportAll "-f";
             script = (importLib {
               # See comments at importLib definition.
-              zpoolCmd="${packages.zfsUser}/sbin/zpool";
-              awkCmd="${pkgs.gawk}/bin/awk";
+              zpoolCmd = "${cfgZfs.package}/sbin/zpool";
+              zfsCmd = "${cfgZfs.package}/sbin/zfs";
               inherit cfgZfs;
             }) + ''
               poolImported "${pool}" && exit
```
Maybe @Mic92 (the author of this commit) can clear up what was intended by the removal of `awkCmd`?
