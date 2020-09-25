From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add comments on toPretty failure handling
Date: Fri, 25 Sep 2020 14:31:54 +0000
Message-ID: <98761.patch.188b32a4ea8e@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761/commits/188b32a4ea8e9da9a80095ce5f793a1522df08bf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/generators.nix b/lib/generators.nix
index 40a3ddac06b1..4476df2480da 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -298,11 +298,17 @@ rec {
             result = if args == {} then "<function>" else "<function, args: {${allArgs}}>";
           in printLiteral result;
 
+        # This function evaluates the first argument and passes it to the
+        # function given in the second argument. If the evaluation of the first
+        # argument fails, it return a printer result signaling a failed evaluation
         eval = value: cont:
           let result = builtins.tryEval value; in
           if result.success then cont result.value
           else printLiteral "<failure>";
 
+        # We use `eval` every time we evaluate part of the input value, and for
+        # nothing else, making sure that only input value failures are shown as failures
+        # E.g. failures in the nextState function won't be caught (and they shouldn't)
         result = eval (builtins.typeOf value) (type: {
           null = printLiteral "null";
           bool = printLiteral (if value then "true" else "false");
