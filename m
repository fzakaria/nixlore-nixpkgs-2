From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildBunModules: checkin test as dir not submodule
Date: Sun, 19 Mar 2023 08:41:22 +0000
Message-ID: <221981.patch.4bdeb0ab289d@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981/commits/4bdeb0ab289d767b59f47ee9416bb08fb501a881
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bun                    |   1 -
 pkgs/test/bun/bun.lockb          | Bin 0 -> 1419 bytes
 pkgs/test/bun/default.nix        |   7 +++++++
 pkgs/test/bun/package.json       |  14 ++++++++++++++
 pkgs/test/bun/public/favicon.ico | Bin 0 -> 15406 bytes
 pkgs/test/bun/readme.md          |  21 +++++++++++++++++++++
 pkgs/test/bun/src/index.ts       |  19 +++++++++++++++++++
 pkgs/test/bun/tsconfig.json      |  10 ++++++++++
 8 files changed, 71 insertions(+), 1 deletion(-)
 delete mode 160000 pkgs/test/bun
 create mode 100755 pkgs/test/bun/bun.lockb
 create mode 100644 pkgs/test/bun/default.nix
 create mode 100644 pkgs/test/bun/package.json
 create mode 100644 pkgs/test/bun/public/favicon.ico
 create mode 100644 pkgs/test/bun/readme.md
 create mode 100644 pkgs/test/bun/src/index.ts
 create mode 100644 pkgs/test/bun/tsconfig.json

diff --git a/pkgs/test/bun b/pkgs/test/bun
deleted file mode 160000
index 77aea159ca4d..000000000000
--- a/pkgs/test/bun
+++ /dev/null
@@ -1 +0,0 @@
-Subproject commit 77aea159ca4df669d66df3246c1ec8965a32f836
diff --git a/pkgs/test/bun/bun.lockb b/pkgs/test/bun/bun.lockb
new file mode 100755
index 0000000000000000000000000000000000000000..61934421f07c5790fbd8ac9ff9ac92e699b110f6
GIT binary patch
literal 1419
zcmY#Z)GsYA(of3F(@)JSQ%EY!<4P*c)6L0G&Q8nBN!3luFUn0U(JeFJVq#!m_^9>l
zyz!EEZ#`y;oLD3(a4+S-mb$18<Goj>nla~X<KFU{g#iqh!6X9%2b5-q(hX4h3CJ)o
zyCk)^1jNY5&&vnVAk4|Y(BR6;b0v3Mm0WqQ>VD0&ULn<Q($97Xy;fobDPUk=n8J6D
z8^i`-kPtfmD-%Q>BnQGUKFnfH1_lNL28IR@ALKfiOF?S!VUT)|yd?tzgB1e<*h8!g
z3=AMMK;pz;kQpEhQVXMDY#1L#Gcf$){|ECVND-AVBh*}Eqgix|t{-0XXo_!@!&{w>
z0OyW7&oYI76|Rds5v#zPF4gJPsdmx6yfgGqRnGS0?RPjk*=K&?W!rgp?t_%AqV>C{
zn=vpjz|2LspMinp{q0#(<@yz;3Fk09*ys}(7oa%Vmgk+^1*4<a=6|35Gq{hl_O=aw
z(S<)7b~lR%CU<>2v|ml~fQ7ME>JO*<yQT9%e#R1?AYo##1~fU^Kxr<U;-X}|%)H`~
z#GD*GSW?#uDN0SXQ!p}6D9)@(%}>)&Fi}X%$xP47Pve5v^6x(cfOsJPWkAg<fYMwx
zrN%~f3MRM=0EP7esM-}!nvfolJs^EIpz3*`IgHCD+Q=-n)WS}|$P8|uA*zEx`3RP8
zIGA!0A$bj!(_lG^i80Pd&q&XdfgucPHjG9Mr{dJyveY6y*NT$VqP)bM;F6-uymUJS
zLxlAfaO)eOCVhs|Ts9z=8e(xMsIV!iEJ!WRC@Co@w$j%xN=?r!E-9+i%PYvuD%Q&{
sO4kRuSYH=R=^E*o>sjcPq*vil4>wa^S0B#SHPAEFGY9DeMc-h=0Ed7J4gdfE

literal 0
HcmV?d00001

diff --git a/pkgs/test/bun/default.nix b/pkgs/test/bun/default.nix
new file mode 100644
index 000000000000..7de700fd6fc4
--- /dev/null
+++ b/pkgs/test/bun/default.nix
@@ -0,0 +1,7 @@
+{ pkgs }:
+pkgs.buildBunModules {
+  pname = "bun-hono-example";
+  version = "1.0.87";
+  vendorSha256 = "sha256-ne/9TOoH69/DAtbR0vzEMWy2yTc3F2mRJsOU7ANEGLs=";
+  src = ./.;
+}
diff --git a/pkgs/test/bun/package.json b/pkgs/test/bun/package.json
new file mode 100644
index 000000000000..fd40bf0ef24d
--- /dev/null
+++ b/pkgs/test/bun/package.json
@@ -0,0 +1,14 @@
+{
+  "version": "1.0.87",
+  "name": "test",
+  "devDependencies": {
+    "bun-types": "latest"
+  },
+  "dependencies": {
+    "hono": "^2.2.5"
+  },
+  "scripts": {
+    "start": "bun run src/index.ts"
+  },
+  "module": "src/index.js"
+}
\ No newline at end of file
diff --git a/pkgs/test/bun/public/favicon.ico b/pkgs/test/bun/public/favicon.ico
new file mode 100644
index 0000000000000000000000000000000000000000..543164354afc72a8b8de19830b6b9c06af58c0ae
GIT binary patch
literal 15406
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
D=smC{

literal 0
HcmV?d00001

diff --git a/pkgs/test/bun/readme.md b/pkgs/test/bun/readme.md
new file mode 100644
index 000000000000..20b15e3eaa28
--- /dev/null
+++ b/pkgs/test/bun/readme.md
@@ -0,0 +1,21 @@
+# Hono with Bun runtime
+
+## Getting Started
+
+### Cloning the repo
+
+```sh
+bun create hono ./NAME_HERE
+```
+
+### Development
+
+```
+bun run start
+```
+
+Open http://localhost:3000 with your browser to see the result.
+
+### For more information
+
+See <https://honojs.dev/>
\ No newline at end of file
diff --git a/pkgs/test/bun/src/index.ts b/pkgs/test/bun/src/index.ts
new file mode 100644
index 000000000000..801955af3689
--- /dev/null
+++ b/pkgs/test/bun/src/index.ts
@@ -0,0 +1,19 @@
+import { Hono } from "hono";
+import { serveStatic } from 'hono/serve-static.bun';
+
+const port = parseInt(process.env.PORT) || 3000;
+
+const app = new Hono();
+
+app.use('/favicon.ico', serveStatic({ path: './public/favicon.ico' }));
+
+app.get("/", (c) => {
+  return c.json({ message: "Hello World!" });
+});
+
+console.log(`Running at http://localhost:${port}`);
+
+export default {
+  port,
+  fetch: app.fetch
+};
diff --git a/pkgs/test/bun/tsconfig.json b/pkgs/test/bun/tsconfig.json
new file mode 100644
index 000000000000..a3d4e525d206
--- /dev/null
+++ b/pkgs/test/bun/tsconfig.json
@@ -0,0 +1,10 @@
+{
+    "compilerOptions": {
+      "lib": ["ESNext"],
+      "module": "esnext",
+      "target": "esnext",
+      "moduleResolution": "node",
+      // "bun-types" is the important part
+      "types": ["bun-types"]
+    }
+  }
\ No newline at end of file
