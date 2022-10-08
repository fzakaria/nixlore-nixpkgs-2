From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sat, 08 Oct 2022 13:48:04 +0000
Message-ID: <177733.c1272324566@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1272324566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With roughly two months left until release, can we agree on a bandaid solution, so that the next stable distribution isn't affected?

This makes monitoring the unit for failure pretty much pointless, because 99% of the time it reminds me that I failed to setup a system with snapshotting in mind, but the backup succeeds. But the remaining 1% is issues like this, that prevent the backup entirely:

```
Oct 08 00:04:45 ganymede borgbackup-job-rootBackup-start[598343]: Failed to create/acquire the lock /root/.cache/borg/4242fd7b9a339cf44257506dca7ddeb9f467cf39da23cc682ff50c1075dffe0d/lock.>
```

At this point I'd also consider patching to get piece of mind.

https://github.com/borgbackup/borg/blob/1.2.2/src/borg/archiver.py#L568
https://github.com/borgbackup/borg/blob/1.2.2/src/borg/archiver.py#L830

```patch
diff --git a/src/borg/archiver.py b/src/borg/archiver.py
index 8afc4079..766ec12a 100644
--- a/src/borg/archiver.py
+++ b/src/borg/archiver.py
@@ -565,7 +565,7 @@ def create_inner(archive, cache, fso):
                         self.print_warning('%s: %s', path, e)
                         status = 'E'
                     if status == 'C':
-                        self.print_warning('%s: file changed while we backed it up', path)
+                        print(f'{path}: file changed while we backed it up', file=sys.stderr)
                     self.print_file_status(status, path)
                 if args.paths_from_command:
                     rc = proc.wait()
@@ -827,7 +827,7 @@ def _rec_walk(self, *, path, parent_fd, name, fso, cache, matcher,
             self.print_warning('%s: %s', path, e)
             status = 'E'
         if status == 'C':
-            self.print_warning('%s: file changed while we backed it up', path)
+            print(f'{path}: file changed while we backed it up', file=sys.stderr)
         if not recurse_excluded_dir:
             self.print_file_status(status, path)
