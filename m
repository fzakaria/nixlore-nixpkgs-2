From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "/dev/fd/62: No such file or directory" in init script on nixos-unstable(-small)
Date: Tue, 22 Sep 2020 22:03:38 +0000
Message-ID: <97383.c697006521@nixpkgs.nixlore.dev>
In-Reply-To: <97383@nixpkgs.nixlore.dev>
References: <97383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97383#issuecomment-697006521
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, thanks to my Google-fu, I found a diff that fixes the issue:
```diff
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index 936077b9df1..b628dedf287 100644
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -114,6 +114,7 @@ fi
 # Only at this point are all the necessary prerequisites ready for these commands.
 exec {logOutFd}>&1 {logErrFd}>&2
 if test -w /dev/kmsg; then
+    ln -s /proc/self/fd /dev/fd
     exec > >(tee -i /proc/self/fd/"$logOutFd" | while read -r line; do
         if test -n "$line"; then
             echo "<7>stage-2-init: $line" > /dev/kmsg
```
According to https://www.ducea.com/2009/02/18/linux-tips-bash-completion-devfd62-no-such-file-or-directory/, one of the articles that turned up, this might be caused by udev missing?
