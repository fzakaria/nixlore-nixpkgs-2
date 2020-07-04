From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst-plugins-base: mark as broken
Date: Sat, 04 Jul 2020 16:08:57 +0000
Message-ID: <92261.c653783900@nixpkgs.nixlore.dev>
In-Reply-To: <92261@nixpkgs.nixlore.dev>
References: <92261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92261#issuecomment-653783900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly hacked the in-tree tool (from which the OfBorg rebuild counts got derived) to show just "disappearing" attribute names
```diff
--- a/maintainers/scripts/rebuild-amount.sh
+++ b/maintainers/scripts/rebuild-amount.sh
@@ -85 +85 @@ newPkgs() {
-               nix-env -f "$expr" -qaP --no-name --out-path --show-trace $3 \
+               nix-env -f "$expr" -qaP --no-name --show-trace $3 \
@@ -94 +94 @@ newPkgs() {
-       comm -13 "${list[@]}"
+       comm -23 "${list[@]}"
```
and then
```
$ ./maintainers/scripts/rebuild-amount.sh --print $(git merge-base origin/staging-next HEAD)
```
