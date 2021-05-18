From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fixup! php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Tue, 18 May 2021 15:46:26 +0000
Message-ID: <123535.patch.e84cd647044b@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/e84cd647044b01ef3390cdcd8d9644332a629e4d
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 7c4d63bc4f1d..0ceec2e05730 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -300,12 +300,17 @@ rec {
    *     |       `-- stack.fish -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/fish/vendor_completions.d/stack.fish
    * ...
    *
-
    * # creates multiple outputs, where the `out` output is the result
    * # of combining the main outputs of all packages in `paths`, and
-   * # `bin` and `dev` are the result of combining their corresponding
+   * # `dev` and `man` are the result of combining their corresponding
    * # outputs of all packages in `paths`
-   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "bin" "dev" ]; }
+   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "dev" "man" ]; }
+   *
+   * Note that this means that if a package uses `out` as a secondary
+   * output, you need to explicitly include it if you're interested in
+   * its contents. For example, if you want the `openssl`'s `out`
+   * output, add `pkgs.openssl.out` to `paths`.
+   *
    *
    * symlinkJoin and linkFarm are similar functions, but they output
    * derivations with different structure.
