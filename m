From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] adding a more explicit example to the docs
Date: Sat, 24 Sep 2022 04:31:02 +0000
Message-ID: <192694.patch.b21d11d12414@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694/commits/b21d11d1241411c0c468913eaa27afcd53ddb120
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 0ee31bc911da..3a50ac560b33 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1429,27 +1429,15 @@ The basic idea is that we inject the `mini_compile_commands_client.py` into the
 Whenever the wrapper is executed, it sends the unwrapped compile command to a running `mini_compile_commands_server.py`, which collects them and when shut down, writes a `compile_commands.json`.
 The client server architecture is required to handle parallel builds.
 
-
 The `mini-compile-commands.wrap` function takes a nixpkgs standard environment, and returns a new standard environment with the `mini_compile_commands_client.py` insert into the compiler wrapper as a post wrapper hook and `mini_compile_commands_server.py` in scope.
 
-For example, in the environment
+For example, we can use the following environment to build the linux kernel:
 
 ```
-with (import <nixpkgs> {});
-let llvm = llvmPackages_latest;
-in (mkShell.override {stdenv = ( mini-compile-commands.wrap llvm.stdenv );}) {
-   buildInputs = [ cmake gtest ];
-}
+nix-shell -E "with (import <nixpkgs> {}); linux.override { stdenv = (mini-compile-commands.wrap stdenv); }"
 ```
 
-A `compile_commands.json` file can be produced as follows:
-
-```
-$ mini_compile_commands_server.py compile_commands.json &
-
-# record the pid of the mini_compile_commands_server
-$ PID_OF_MINI_COMPILE_COMMANDS_SERVER=$!
-
-$ <your-build-commands>
-$ kill $PID_OF_MINI_COMPILE_COMMANDS_SERVER
-```
+Clone the linux kernel source tree, and spawn two shells with the above command.
+In the first run `mini_compile_commands_server.py compile_commands.json`.
+In the second run `make $makeFlags defconfig -j $(nproc); make $makeFlags -j $(nproc)`.
+Once the build has finished, close `mini_compile_commands_server.py` and a `compile_commands.json` will be generated.
