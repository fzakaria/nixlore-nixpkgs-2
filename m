From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Tue, 08 Jun 2021 19:10:52 +0000
Message-ID: <126248.patch.9be8fe4ed431@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248/commits/9be8fe4ed431b39a4d9af4d7eb0c4b7270a88178
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"exec -a NAME" calls to interpreted shebang scripts are substituted

as execve(shbangbin, [<evtl only shebang arg>, <scriptfile>]). As you
can see, NAME is lost. `man execve` makes it clear (w.r.t. interpreted
scripts):

> Note that there is
> no way to get the argv[0] that was passed to the execve() call.

This commit adds a promise / contract to the make wrapper, so that
scripts can have **at least a chance** of knowing what their author
has originally had intended for argv[0] to be in the first place.
---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 8b7012677cd5..8ded2f950cb7 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -101,6 +101,7 @@ makeWrapper() {
         elif [[ "$p" == "--argv0" ]]; then
             argv0="${params[$((n + 1))]}"
             n=$((n + 1))
+            echo "export __NIX_ARGV0=\"$argv0\"  # a promise to interpreted shebang scripts: exec -a NAME has no effect"
         else
             die "makeWrapper doesn't understand the arg $p"
         fi
