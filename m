From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i18next-cli: 1.96.1 -> 1.98.0
Date: Sun, 13 Dec 2026 10:28:44 +0000
Message-ID: <601783.patch.8e1779b37a72@nixpkgs.nixlore.dev>
In-Reply-To: <601783@nixpkgs.nixlore.dev>
References: <601783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601783/commits/8e1779b37a720afe2be9cd5ff46610fe92b787e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i1/i18next-cli/package-lock.json | 687 +++++++++---------
 pkgs/by-name/i1/i18next-cli/package.nix       |   6 +-
 2 files changed, 350 insertions(+), 343 deletions(-)

diff --git a/pkgs/by-name/i1/i18next-cli/package-lock.json b/pkgs/by-name/i1/i18next-cli/package-lock.json
index aaaa1f3bdf5d..7991b10af96a 100644
--- a/pkgs/by-name/i1/i18next-cli/package-lock.json
+++ b/pkgs/by-name/i1/i18next-cli/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "i18next-cli",
-  "version": "1.96.1",
+  "version": "1.98.0",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "i18next-cli",
-      "version": "1.96.1",
+      "version": "1.98.0",
       "license": "MIT",
       "dependencies": {
         "@croct/json5-parser": "^0.2.2",
@@ -20,7 +20,7 @@
         "commander": "15.1.0",
         "glob": "14.0.6",
         "html-parse-stringify": "^4.0.1",
-        "i18next": "27.2.2",
+        "i18next": "^27.0.1",
         "i18next-resources-for-ts": "^2.1.2",
         "jiti": "^2.7.0",
         "jsonc-parser": "^3.3.1",
@@ -28,7 +28,7 @@
         "messageformat": "^4.1.0",
         "minimatch": "11.0.9",
         "nano-spawn": "3.0.0",
-        "react-i18next": "18.0.3",
+        "react-i18next": "^18.0.0",
         "yaml": "^2.9.1",
         "yocto-spinner": "^1.2.2"
       },
@@ -60,9 +60,9 @@
       }
     },
     "node_modules/@babel/helper-string-parser": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.15.tgz",
-      "integrity": "sha512-C2FuapQ2Kh1OnVHAoLi5rD3GBJ8COb9Q609T6HEpLqaBAo560PDP5OxBE5dCI/h951MBO/+bCUYU5SZ+8ZlV+w==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.17.tgz",
+      "integrity": "sha512-iY5lvqFhfgMXp4o4zWads4NvQZXizBxzCoADPOgFMcMwk1XefAdBJbc9i1y94aflY57lokjOjRTa3AOOW9R7BQ==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -70,9 +70,9 @@
       }
     },
     "node_modules/@babel/helper-validator-identifier": {
-      "version": "7.29.7",
-      "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.7.tgz",
-      "integrity": "sha512-qehxGkRj55h/ff8EMaJ+cYhyaKlHIxqYDn682wQD7RNp9UujOQsHog2uS0r2vzr4pW+sXf90NeeayjcNaX3fFg==",
+      "version": "7.29.17",
+      "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.17.tgz",
+      "integrity": "sha512-AG+olLB+teKhkQ2WYJeaZqJwNLjtWTz1waQIP/tEYITzVzpdHLP7IXx2c/bH2JTsNCgvWlkqdCv91xcb8lul8Q==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -80,13 +80,13 @@
       }
     },
     "node_modules/@babel/parser": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.15.tgz",
-      "integrity": "sha512-RpKWyisHoP81twtSCgmE02iU0RnPcq1DN5bBEbpUePrjA9Q3wXhufnCJrrayPpoZieqFh3zyZQqwtSK0gGccRA==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.19.tgz",
+      "integrity": "sha512-zLFoY8ICIT25yZLAN+y6TwE6B2tCqS0N68EKlsIIaF+7l2uYt10aytozcrz8rd3NIyYSJmDPw1cGmsHj0ePprg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/types": "^7.29.15"
+        "@babel/types": "^7.29.18"
       },
       "bin": {
         "parser": "bin/babel-parser.js"
@@ -96,23 +96,23 @@
       }
     },
     "node_modules/@babel/runtime": {
-      "version": "7.29.16",
-      "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.16.tgz",
-      "integrity": "sha512-LKBjGopxrQE0aFucNL69OyyyF143MOWUULEOftU3oCgyD35Sy84UUpVnt/sNvTb7ZmCyALSt7om+fojlW35zYQ==",
+      "version": "7.29.19",
+      "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.19.tgz",
+      "integrity": "sha512-+JezpAGYSxs8/Yd+4fNxF/LkLzqd/YXn6RGpTsU4peX1EhXkUUYJ/A4fgEDh74BRCaznV/1jaN7ovUS+xN/Hbg==",
       "license": "MIT",
       "engines": {
         "node": ">=6.9.0"
       }
     },
     "node_modules/@babel/types": {
-      "version": "7.29.15",
-      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.15.tgz",
-      "integrity": "sha512-/XKpKDakL//LZ66bq1XsZOswuqeI5MZqPLDu18o3XdkU1fNJ7bdPtzgnc4ZNS+bBGHV0FJG8jjb8SwcC3nNVQQ==",
+      "version": "7.29.18",
+      "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.18.tgz",
+      "integrity": "sha512-mE7CnaDw8d6YZeACu9N6OVAI/XJ0G4QmWGBfQ0jC+1UOvZheAwPeygLhDZ1sCce9lR4q/NuCfa4r6Jqs86Mgcg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@babel/helper-string-parser": "^7.29.15",
-        "@babel/helper-validator-identifier": "^7.29.7"
+        "@babel/helper-string-parser": "^7.29.17",
+        "@babel/helper-validator-identifier": "^7.29.17"
       },
       "engines": {
         "node": ">=6.9.0"
@@ -367,9 +367,9 @@
       }
     },
     "node_modules/@inquirer/ansi": {
-      "version": "2.1.1",
-      "resolved": "https://registry.npmjs.org/@inquirer/ansi/-/ansi-2.1.1.tgz",
-      "integrity": "sha512-WwCc5T9554vU/M3W6mztOJvZK/5RgMwQsGlSZSZpKA/H2IfsTWIPdn1WiS8+HHjhe3H0IsmQCXUlDbvGM6vvuA==",
+      "version": "2.1.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/ansi/-/ansi-2.1.2.tgz",
+      "integrity": "sha512-gs91nc/KlpNAEWKdSrxZ+Sqwv/IxWMXvGkORdr0gmAz1eDre1o9Y7RCusRMS78TvUyNGiy+nPjQpIsMk2FDZfg==",
       "license": "MIT",
       "engines": {
         "node": ">=23.5.0 || ^22.13.0 || ^20.17.0"
@@ -397,14 +397,14 @@
       }
     },
     "node_modules/@inquirer/core": {
-      "version": "12.1.1",
-      "resolved": "https://registry.npmjs.org/@inquirer/core/-/core-12.1.1.tgz",
-      "integrity": "sha512-JrVSjoB/+B4le+A/0GyZGv/oIK30KgGNUA0eVtEMNQLUmdpizfyXM0zglUZnwTtHLjpKGRlU/q6Iv5z2GYQw9w==",
+      "version": "12.1.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/core/-/core-12.1.2.tgz",
+      "integrity": "sha512-nKOyNA7cimSDAxFP0P4kl4cOpt1FsGghAlh/PQBoHoz4tKmg9PWhlGD2OEJMuZevR3g8X4SVNrIo7Z6iRzCC4Q==",
       "license": "MIT",
       "dependencies": {
-        "@inquirer/ansi": "^2.1.1",
+        "@inquirer/ansi": "^2.1.2",
         "@inquirer/figures": "^2.1.1",
-        "@inquirer/type": "4.3.1",
+        "@inquirer/type": "4.3.2",
         "cli-width": "^4.1.0",
         "fast-string-width": "^3.0.2",
         "fast-wrap-ansi": "^0.2.0",
@@ -424,9 +424,9 @@
       }
     },
     "node_modules/@inquirer/core/node_modules/@inquirer/type": {
-      "version": "4.3.1",
-      "resolved": "https://registry.npmjs.org/@inquirer/type/-/type-4.3.1.tgz",
-      "integrity": "sha512-WzfM7UPG5F8fhKPey5pTkAZQrGcGjOHbm6YLotuDdiuAkXEHiHSZh59yNeZs4RyrMHcZEZrl+GOcuLzzfLKJqg==",
+      "version": "4.3.2",
+      "resolved": "https://registry.npmjs.org/@inquirer/type/-/type-4.3.2.tgz",
+      "integrity": "sha512-8qv52TJcz1pUvUcZ4VFJ2xSQQEI3DVbCUJFfVORQ6qAqgb8XaUuNZaZ6ET3D8p9ZBv2dWvNAKPamXNYk+o2vig==",
       "license": "MIT",
       "engines": {
         "node": ">=23.5.0 || ^22.13.0 || ^20.17.0"
@@ -1054,9 +1054,9 @@
       "license": "MIT"
     },
     "node_modules/@oxc-project/types": {
-      "version": "0.160.0",
-      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.160.0.tgz",
-      "integrity": "sha512-gw4k9syEmnckbOgw2A2FU1TBDdX9hfwV9jEn/uio65pguPzwWiXQS3OIJDMEhv9m06tj9XiEe6RoD0YA+LgreA==",
+      "version": "0.161.0",
+      "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.161.0.tgz",
+      "integrity": "sha512-9vJdwWhmlmA/bqykS4fdREI7aDvCjoYucXAB8ARsIZWFLx/1NeNXhTPgQab6ZuDp99exJXBlY1mY/oJf7rXYqg==",
       "dev": true,
       "license": "MIT",
       "peer": true,
@@ -1065,9 +1065,9 @@
       }
     },
     "node_modules/@rolldown/binding-android-arm-eabi": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.3.4.tgz",
-      "integrity": "sha512-xCW8CkL/ualx/SbYqeG9iK87lJCZGDQ0soE+kaORJ0Bd+pHALyE4qK7BStmEAyYWLEzZ3/biSIpA6/7GDFvzIg==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.4.0.tgz",
+      "integrity": "sha512-XvouOmCwiV6erLhn4u3gtzT3RE/tXmtG+0HS4r7t1sbUmSLzK4ZUsi8/dexfb/jGEgmjdh+9vWjsOz6pjpHw0Q==",
       "cpu": [
         "arm"
       ],
@@ -1083,9 +1083,9 @@
       }
     },
     "node_modules/@rolldown/binding-android-arm64": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.3.4.tgz",
-      "integrity": "sha512-5lifIO+b/prcM9sx/bkPN4w6UEToEfQ3gjhx0+0neuL+dkYskI792CfAq03T51jc8JFcaYXs2hi3l8RjiH/VWQ==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.4.0.tgz",
+      "integrity": "sha512-Yp+iVZ3jPyljcLjH+0uJvcWZ4Gn92+hSoWyEJ76YL7LlPT1D5jxIdhi7tFdAJcszVVHn0bE3XnjWtoeMrQnGjA==",
       "cpu": [
         "arm64"
       ],
@@ -1101,9 +1101,9 @@
       }
     },
     "node_modules/@rolldown/binding-darwin-arm64": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.3.4.tgz",
-      "integrity": "sha512-RCgxTI4AJQxhVF//BI3ImQOsXTHrF4Eg+f99jBy8WoETA2kSEGFxpnrVmW0leQq/2aBR4R5AC6csmy3rc66e3Q==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.4.0.tgz",
+      "integrity": "sha512-vROGxLbehwpEJznzoVmAt6unArrRCBVTXAaBnldxHCASDhenMULoPjqZzkWwnQ3/20C/pERj/adTTr9PQynl6w==",
       "cpu": [
         "arm64"
       ],
@@ -1119,9 +1119,9 @@
       }
     },
     "node_modules/@rolldown/binding-darwin-x64": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.3.4.tgz",
-      "integrity": "sha512-zNPJVVPUaDEj+L0lImoK3rFv2b+Z5gNijI6DWu/fcD3/1TfmRXKb9ZyxbSN+2AhlctqjbNzUvCsMa+EBhnEM4Q==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.4.0.tgz",
+      "integrity": "sha512-A12NhHpNYUBQn6zyQ3Di58VvGdcJID2Knd0+fjOiEA9AnOYl/A4D61skc/J/2DNU4XUB6v59ALhuJQwPUFxXXw==",
       "cpu": [
         "x64"
       ],
@@ -1137,9 +1137,9 @@
       }
     },
     "node_modules/@rolldown/binding-freebsd-x64": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.3.4.tgz",
-      "integrity": "sha512-upP6g7ZIRy5by1RDQ/EphHIdJ5xK0eUD7sUgfZFWJ49s4XdbYsIvIlAPtrFpayR70Hhf9J22lb4Pm8/9FhrZmg==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.4.0.tgz",
+      "integrity": "sha512-JQEGbCIyh3JiOZwWd4R4AJUSo0g6f4jdsJIkgFizVqw/57rc8j4a3VAw8gJUehSXTH0ZDPSUJWTvuexqZj63lQ==",
       "cpu": [
         "x64"
       ],
@@ -1155,9 +1155,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-arm-gnueabihf": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.3.4.tgz",
-      "integrity": "sha512-SAX5C5+poMLCxu8dkPF6h5yst40rkzs+9Y3cbPn2OFSydmHjAEprrGi64zGgnYyPIVZfdGUFqJ2fJbfbnHI+mA==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.4.0.tgz",
+      "integrity": "sha512-uIqIOaVL+fXepn9456vCfc6kd1Vej9juCiQHP55tifjtKOvl6k4zVTeEUNcJUHXCSSmDgcTuvMtQU8o9SaDQrQ==",
       "cpu": [
         "arm"
       ],
@@ -1173,9 +1173,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-arm64-gnu": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.3.4.tgz",
-      "integrity": "sha512-nwHqdlRZS6GWBef3dG5/pMY6RNTBBUjj7s0Da+m6xsFpe7jx6IC46SLZcCu8f46JOfCovZmwnrz51EzGE+7Fyw==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.4.0.tgz",
+      "integrity": "sha512-OLLIjbthXdV25tvt0t/Jg1lOQb3BIIBRd3FwBpIR8w5pLJW5RkWwEEU6izcmh8kTBFOz79MKukqNrt5BNuYLCw==",
       "cpu": [
         "arm64"
       ],
@@ -1194,9 +1194,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-arm64-musl": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.3.4.tgz",
-      "integrity": "sha512-Gr78X2ur/AgLCkmZgHffk/FerIX8S5zb/eII4bCcvJo0ANzeXhTShahdNbpnY6bpiszIAgIfiuKS9ziziWsamw==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.4.0.tgz",
+      "integrity": "sha512-m82cq/8eVjEwNHiqY50PWlMUH7H41PJVuj4B5i6oHjRLvst5uelqfE4ssd+pOcRW0bFn4cyzZ50gXimZghlwSg==",
       "cpu": [
         "arm64"
       ],
@@ -1215,9 +1215,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-ppc64-gnu": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.3.4.tgz",
-      "integrity": "sha512-o9Wcn8nWrsQasaBRYM4d//FwhlBsTJYWkPVlhlt6FwzpwEoovY4IopRZjk5Fq3+ntRuSDORJjF/nA8sFeF2q6w==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.4.0.tgz",
+      "integrity": "sha512-PE0c4F0YSFEu8Ce0QnCoI63gtFQqT2WrJM2PGN3lcR0iXL6CNLMx9h2NrGf4nOWurIvjKBUx8SJ0ol11jNvj+Q==",
       "cpu": [
         "ppc64"
       ],
@@ -1236,9 +1236,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-s390x-gnu": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.3.4.tgz",
-      "integrity": "sha512-UDWu4jkVcx2kiBKm3Ec//4lVCbeTWj8gmJ9SyLWCdLWtTlyq7fQVeVV/14nXvRtSLErvJ2+yA/Ux5taS31Y17Q==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.4.0.tgz",
+      "integrity": "sha512-dZdyz6Jopus+HPoGUnFu+y2zJoBdueWw+WV1B3nOaKi//sUnxp6gjLNYlb/srfPnFR/aSX4n3JbdhclzZgDRDA==",
       "cpu": [
         "s390x"
       ],
@@ -1257,9 +1257,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-x64-gnu": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.3.4.tgz",
-      "integrity": "sha512-W9mGtTa0w4fWh8RLMNPyaEhhcuqUfO07Q4I1bBc4PDMNg7gQSw0yPQNQ3D0qwbkXwxbyL4YrIzc8n6k1vuFExQ==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.4.0.tgz",
+      "integrity": "sha512-ORhO42q6+vHmpu9jns2WB3WoBYGLJLJYqtFJLRow0J+WqdGls0W6WTfYIPS6U0/j4JRzkcdH/KEAi1Pa83mcjQ==",
       "cpu": [
         "x64"
       ],
@@ -1278,9 +1278,9 @@
       }
     },
     "node_modules/@rolldown/binding-linux-x64-musl": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.3.4.tgz",
-      "integrity": "sha512-8B+ofyQZ7/aCmkqnyMonPr5zKLqMVNczhRGFNtdIuItiwNn8iQWJawMq2E58r7bxD1XEbtRRsULY/eCWwZQ01Q==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.4.0.tgz",
+      "integrity": "sha512-7vfFdVAExGFf2Kh9RDJKtID/M/p/BDohXjWXHonANmFu+cPgYqpTFjsm7KgBkKnBo1LYcz4yTn1QISl+W9GGzw==",
       "cpu": [
         "x64"
       ],
@@ -1299,9 +1299,9 @@
       }
     },
     "node_modules/@rolldown/binding-openharmony-arm64": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.3.4.tgz",
-      "integrity": "sha512-TlD0FSZaC7o2B4NCe9V5N11ugTnhzTM9ksj4sgRLvrKosDzjEkvlsTX3ehkw4ZlPv8AADimZZTvJGEa16pfXug==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.4.0.tgz",
+      "integrity": "sha512-xR9cPk5OrPYlvVfbnI9VdomeeGweeuVAlcZ+KepplkhRkmG3+ySWW7tAvdPCfH0qXprZUSYUrK5zeGH8/YsyEw==",
       "cpu": [
         "arm64"
       ],
@@ -1317,9 +1317,9 @@
       }
     },
     "node_modules/@rolldown/binding-wasm32-wasi": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.3.4.tgz",
-      "integrity": "sha512-jwO8P3o53ygo7b5061B7BeaJ1BGv3BKZ6jroFdw/01qWry7Z+qNBlDvulzbTle5s/A0Fc1FRgsTxrke9DvsSbA==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.4.0.tgz",
+      "integrity": "sha512-Bi7qc/VJz4duyeXTJ1nI0HO/D+maonNcInrCFx3llXWWVJvZWRWpWUPNnGcdmf9X+cZtX0vJaFWC7dVUKFGpvw==",
       "cpu": [
         "wasm32"
       ],
@@ -1328,16 +1328,16 @@
       "optional": true,
       "peer": true,
       "dependencies": {
-        "@oxc-project/types": "0.160.0"
+        "@oxc-project/types": "0.161.0"
       },
       "engines": {
         "node": "^20.19.0 || ^22.13.0 || >=23.5.0"
       }
     },
     "node_modules/@rolldown/binding-win32-arm64-msvc": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.3.4.tgz",
-      "integrity": "sha512-8adGMrNtrdzi2WD1ozhYapER59gD8Q/DV6SCKJlyG2HqULPdeQUBvMa33lTsiEYwIqTZUaIU2MmvPp5f1wbtXA==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.4.0.tgz",
+      "integrity": "sha512-/MMbq8Mi+juPmbS28EBuGF9ehP3iN2ExyxuZFae8msWHV0bOsxGD4/9GS/awOTy351CakTPUMBWRHFXdKYjFgw==",
       "cpu": [
         "arm64"
       ],
@@ -1353,9 +1353,9 @@
       }
     },
     "node_modules/@rolldown/binding-win32-x64-msvc": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.3.4.tgz",
-      "integrity": "sha512-rIMjtESdXJCIoOiUTroQ1Y1rjVDZkuUVRUxs3APX2vNv175D7TDWvzdELiIhzGq9cUNUFat+co+PTmPHPqSREg==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.4.0.tgz",
+      "integrity": "sha512-5o9rlhYacTJjg6lmW/FxDNzVUhXja0OIsEZ0eexT5aauCaFlWu4bv5zCt2ZcXq3Wq2C6RWSEHjBemldmwIOj4A==",
       "cpu": [
         "x64"
       ],
@@ -1371,27 +1371,27 @@
       }
     },
     "node_modules/@rolldown/pluginutils": {
-      "version": "1.1.1",
-      "resolved": "https://registry.npmjs.org/@rolldown/pluginutils/-/pluginutils-1.1.1.tgz",
-      "integrity": "sha512-glFIJDvLNDtJhT9qrMFWLPbvS+skxgt4L0K8Ei2YtnhPysAJnsI7nyxSJxKj4ADeKX0OLjC4ntRkwpLOoS3rwA==",
+      "version": "1.1.2",
+      "resolved": "https://registry.npmjs.org/@rolldown/pluginutils/-/pluginutils-1.1.2.tgz",
+      "integrity": "sha512-9r1cDtD0TxNBF9lVoW3Xj29xy+K+6581w4SN++wpqCDp+PG7i6hL1iU6H3pxy0ULkApALahn4s8uvN/AsKAIWA==",
       "dev": true,
       "license": "MIT"
     },
     "node_modules/@rollup/plugin-replace": {
-      "version": "6.0.3",
-      "resolved": "https://registry.npmjs.org/@rollup/plugin-replace/-/plugin-replace-6.0.3.tgz",
-      "integrity": "sha512-J4RZarRvQAm5IF0/LwUUg+obsm+xZhYnbMXmXROyoSE1ATJe3oXSb9L5MMppdxP2ylNSjv6zFBwKYjcKMucVfA==",
+      "version": "6.1.0",
+      "resolved": "https://registry.npmjs.org/@rollup/plugin-replace/-/plugin-replace-6.1.0.tgz",
+      "integrity": "sha512-u9ZL8+PvVzmxNooC718/aVLgjfO6tNFvkeyN22WALuvhLZfjlhG98dd9adKpUkQ3mWkxzZT2g8irRwf2Mk9dhA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@rollup/pluginutils": "^5.0.1",
+        "@rollup/pluginutils": "^5.6.0",
         "magic-string": "^0.30.3"
       },
       "engines": {
         "node": ">=14.0.0"
       },
       "peerDependencies": {
-        "rollup": "^1.20.0||^2.0.0||^3.0.0||^4.0.0"
+        "rollup": "^1.20.0||^2.0.0||^3.0.0||^4.0.0||^5.0.0"
       },
       "peerDependenciesMeta": {
         "rollup": {
@@ -1410,9 +1410,9 @@
       }
     },
     "node_modules/@rollup/plugin-terser": {
-      "version": "1.0.2",
-      "resolved": "https://registry.npmjs.org/@rollup/plugin-terser/-/plugin-terser-1.0.2.tgz",
-      "integrity": "sha512-+UihHnuLnQDQ/9wog7ym+7oawCXkjTIo0WwkK7s//0mkktTN0VhYk6fGVxH+NtGzW064w5RCGgreMDxRVhHCzw==",
+      "version": "1.1.0",
+      "resolved": "https://registry.npmjs.org/@rollup/plugin-terser/-/plugin-terser-1.1.0.tgz",
+      "integrity": "sha512-b6C6M5XyeKyMe+gmoquyRmrKEmaBfgHO1A/Z5NHDV060ECJEfmi4XV/7UuPm2UcT9IHmB65l0Hmi7ZZYSPRAtA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -1424,7 +1424,7 @@
         "node": ">=20.0.0"
       },
       "peerDependencies": {
-        "rollup": "^2.0.0||^3.0.0||^4.0.0"
+        "rollup": "^2.0.0||^3.0.0||^4.0.0||^5.0.0"
       },
       "peerDependenciesMeta": {
         "rollup": {
@@ -1433,20 +1433,20 @@
       }
     },
     "node_modules/@rollup/plugin-typescript": {
-      "version": "12.3.1",
-      "resolved": "https://registry.npmjs.org/@rollup/plugin-typescript/-/plugin-typescript-12.3.1.tgz",
-      "integrity": "sha512-+dT5iMCxLNOCdaCGvGQpLhBpWdnKlPNMU/hvVLKgQgHuBlRFABi1Y6YxXg7ajqnsHRA53Tkdm3Vu1P+qn9HQ7Q==",
+      "version": "12.4.0",
+      "resolved": "https://registry.npmjs.org/@rollup/plugin-typescript/-/plugin-typescript-12.4.0.tgz",
+      "integrity": "sha512-uoPHN8pMUiscraTNDqgGujU4UI5jmmhz9h1GLwJO0OasHBpYInFr0gann+lkCxnna15Ow2kKhxygkEThpJ1DRw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@rollup/pluginutils": "^5.1.0",
+        "@rollup/pluginutils": "^5.6.0",
         "resolve": "^1.22.1"
       },
       "engines": {
         "node": ">=14.0.0"
       },
       "peerDependencies": {
-        "rollup": "^2.14.0||^3.0.0||^4.0.0",
+        "rollup": "^2.14.0||^3.0.0||^4.0.0||^5.0.0",
         "tslib": "*",
         "typescript": ">=3.7.0"
       },
@@ -1460,21 +1460,21 @@
       }
     },
     "node_modules/@rollup/pluginutils": {
-      "version": "5.5.1",
-      "resolved": "https://registry.npmjs.org/@rollup/pluginutils/-/pluginutils-5.5.1.tgz",
-      "integrity": "sha512-P9ZvnfouRu4MSC+ilERaw6FmZs8zqKhpHxEs4aGDGWQAMzQGXnhvCSvoNwokfNvdt7t3Y5Y4p6gStQgezeIqug==",
+      "version": "5.6.1",
+      "resolved": "https://registry.npmjs.org/@rollup/pluginutils/-/pluginutils-5.6.1.tgz",
+      "integrity": "sha512-UlITTvTz384lAedpWucinI8jncqZ8tTf4CqupMVwu5NAoLYkugx4qQuw6WhST2gYKjg5UKiklmg32imWF2bX8Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@types/estree": "^1.0.0",
         "estree-walker": "^2.0.2",
-        "picomatch": "^4.0.2"
+        "picomatch": "^4.0.4"
       },
       "engines": {
         "node": ">=14.0.0"
       },
       "peerDependencies": {
-        "rollup": "^1.20.0||^2.0.0||^3.0.0||^4.0.0"
+        "rollup": "^1.20.0||^2.0.0||^3.0.0||^4.0.0||^5.0.0"
       },
       "peerDependenciesMeta": {
         "rollup": {
@@ -2220,13 +2220,6 @@
       "dev": true,
       "license": "MIT"
     },
-    "node_modules/@types/esrecurse": {
-      "version": "4.3.1",
-      "resolved": "https://registry.npmjs.org/@types/esrecurse/-/esrecurse-4.3.1.tgz",
-      "integrity": "sha512-xJBAbDifo5hpffDBuHl0Y8ywswbiAp/Wi7Y/GtAgSlZyIABppyurxVueOPE8LUQOxdlgi6Zqce7uoEpqNTeiUw==",
-      "dev": true,
-      "license": "MIT"
-    },
     "node_modules/@types/estree": {
       "version": "1.0.11",
       "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.11.tgz",
@@ -2253,9 +2246,9 @@
       "license": "MIT"
     },
     "node_modules/@types/node": {
-      "version": "26.6.11",
-      "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.11.tgz",
-      "integrity": "sha512-uUyQ2XLEz+EXh34lmS3GhKrkqn/8FU7KUiKRpk347At2bmnMVWss45yz8b4FG/tUtmV1tV/+TVkITItPROyeeQ==",
+      "version": "26.6.12",
+      "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.12.tgz",
+      "integrity": "sha512-h66s0eBOU3ft10iH445vz5xkINr7pxStqYUwrKDsTPlSFX8cpr95NvPL7//EXRZSWHAS5lhQMp+sRWO5a3teXg==",
       "devOptional": true,
       "license": "MIT",
       "dependencies": {
@@ -2365,15 +2358,15 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-8.74.0.tgz",
-      "integrity": "sha512-CV3Y3la8l3F9ANfxcfpgSSiQgJTe4IeLEoZV4O/gcW86Ugp8X6SKiQ0vm+QegXaRIbbDMokZZSF3A1CgiU/kPw==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/type-utils/-/type-utils-8.75.0.tgz",
+      "integrity": "sha512-Btuk2h4MGSPwgwssHV7NNwhZMobMD6X37SMsIazKc83g4jDqocXsAlCaR0HZP/ro/pxsleEqpIUujWu7qZRnyQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/typescript-estree": "8.74.0",
-        "@typescript-eslint/utils": "8.74.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/typescript-estree": "8.75.0",
+        "@typescript-eslint/utils": "8.75.0",
         "debug": "^4.4.3",
         "ts-api-utils": "^2.5.0"
       },
@@ -2390,14 +2383,14 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/project-service": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.74.0.tgz",
-      "integrity": "sha512-z/mymuE+JlEeSFIv3Mo70EvgG1Zz74Hl0IDfExfXutARAP834bt+MppTD7mVAwmZO0GdxdOAi0jbTam749eH6g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
+      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.74.0",
-        "@typescript-eslint/types": "^8.74.0",
+        "@typescript-eslint/tsconfig-utils": "^8.75.0",
+        "@typescript-eslint/types": "^8.75.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -2412,9 +2405,9 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.74.0.tgz",
-      "integrity": "sha512-p07wAuaS6BjCYgOSXKJi4YhvTnAf7fiG37e9THcpnYaQEt2QiTTYZWKwUFNgeRiywiMudazhzgddAirZ0GgHtQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
+      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2429,9 +2422,9 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/types": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.74.0.tgz",
-      "integrity": "sha512-MpnMrJCVNpP1iVL8NiHkQZgQqIMBH5ewDGUPBh1pqQXwFtMFjsl1M03QcYPXmv6stCKEiF0PN7CGbU1ZbXFzEA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
+      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2443,16 +2436,16 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.74.0.tgz",
-      "integrity": "sha512-wL348k6l92DNG+kPP5rVpKwNBoz7a3xRZy3TPKc1uymQttd7u7gcMv3eENmcuh4CjC4mO3FTM0DYstFXMyDLuw==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
+      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.74.0",
-        "@typescript-eslint/tsconfig-utils": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/project-service": "8.75.0",
+        "@typescript-eslint/tsconfig-utils": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -2477,13 +2470,13 @@
       }
     },
     "node_modules/@typescript-eslint/type-utils/node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.74.0.tgz",
-      "integrity": "sha512-XSZmOtMUbWCBIM+2BK134FyMFxmll1mW2mPLk/PSwYQYzGIPMgJAqL929U4qXVizLv7Xq5b7r41/o7Ombuwk0g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
+      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/types": "8.75.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -2543,16 +2536,16 @@
       }
     },
     "node_modules/@typescript-eslint/utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.74.0.tgz",
-      "integrity": "sha512-IpWXPxXXomzxyTcvjhZJexgdvtTR1TooLAPpuxzaGqQ8BHll1lf4Ysp/BTE/l0U5TJ+x1j7B4bEM8pLRrvY+XA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/utils/-/utils-8.75.0.tgz",
+      "integrity": "sha512-VEYPv7w9qaqhXWmrueSMdKvlMUyPKYzXuIaJNQsns/l/fcS/2mZ3RmL1RyW9fnO3Q+odgu7SF/Qv1idQigaAlQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/eslint-utils": "^4.9.1",
-        "@typescript-eslint/scope-manager": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/typescript-estree": "8.74.0"
+        "@typescript-eslint/scope-manager": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/typescript-estree": "8.75.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -2567,14 +2560,14 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/project-service": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.74.0.tgz",
-      "integrity": "sha512-z/mymuE+JlEeSFIv3Mo70EvgG1Zz74Hl0IDfExfXutARAP834bt+MppTD7mVAwmZO0GdxdOAi0jbTam749eH6g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
+      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.74.0",
-        "@typescript-eslint/types": "^8.74.0",
+        "@typescript-eslint/tsconfig-utils": "^8.75.0",
+        "@typescript-eslint/types": "^8.75.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -2589,14 +2582,14 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.74.0.tgz",
-      "integrity": "sha512-kpOdpu4CpWN5U38ox3f727DwWRBtUAVhyUJtqTBYe5gf2wYoxac7PgKP14txrxN7ICVtcjlLdzjqfRgpSnDKvQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.75.0.tgz",
+      "integrity": "sha512-c3F79eSLeoPUA1fHaazW9yaGGWms685tI776J97YYaQhcf+k5FggeOeQdc8TAkXixsSOMSbwFkCzCG21Dc/xeg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0"
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -2607,9 +2600,9 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.74.0.tgz",
-      "integrity": "sha512-p07wAuaS6BjCYgOSXKJi4YhvTnAf7fiG37e9THcpnYaQEt2QiTTYZWKwUFNgeRiywiMudazhzgddAirZ0GgHtQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
+      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2624,9 +2617,9 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/types": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.74.0.tgz",
-      "integrity": "sha512-MpnMrJCVNpP1iVL8NiHkQZgQqIMBH5ewDGUPBh1pqQXwFtMFjsl1M03QcYPXmv6stCKEiF0PN7CGbU1ZbXFzEA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
+      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -2638,16 +2631,16 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.74.0.tgz",
-      "integrity": "sha512-wL348k6l92DNG+kPP5rVpKwNBoz7a3xRZy3TPKc1uymQttd7u7gcMv3eENmcuh4CjC4mO3FTM0DYstFXMyDLuw==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
+      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.74.0",
-        "@typescript-eslint/tsconfig-utils": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/project-service": "8.75.0",
+        "@typescript-eslint/tsconfig-utils": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -2672,13 +2665,13 @@
       }
     },
     "node_modules/@typescript-eslint/utils/node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.74.0.tgz",
-      "integrity": "sha512-XSZmOtMUbWCBIM+2BK134FyMFxmll1mW2mPLk/PSwYQYzGIPMgJAqL929U4qXVizLv7Xq5b7r41/o7Ombuwk0g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
+      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/types": "8.75.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -3061,9 +3054,9 @@
       }
     },
     "node_modules/@vitest/istanbul-lib-coverage": {
-      "version": "2.1.1",
-      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-coverage/-/istanbul-lib-coverage-2.1.1.tgz",
-      "integrity": "sha512-pF9nMHHuyQzyEXdkWX3d4wElEKjymfL5TEoofegJn/jK2WjmTLOcJKfJ7/YwYGYdbZf8Ebrt4VDUoBPiTuO9zg==",
+      "version": "2.1.2",
+      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-coverage/-/istanbul-lib-coverage-2.1.2.tgz",
+      "integrity": "sha512-mxwk2fF80a6eqWCR2U7BCuK3WRWtssgPqJewEwmWlwbxpkz5axOSENmflPRsjOdCXc1cr2Gpam1reM3zlyuLzg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -3071,13 +3064,13 @@
       }
     },
     "node_modules/@vitest/istanbul-lib-report": {
-      "version": "2.1.1",
-      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-report/-/istanbul-lib-report-2.1.1.tgz",
-      "integrity": "sha512-Qba+8OpQQAbWrmq3u1olh6jqE/vyW4OYJe6TLrrTBpXhjJhbY7Os69wyVvMQmNA64KJhGd5nQ/c7l4io8tPCHQ==",
+      "version": "2.1.2",
+      "resolved": "https://registry.npmjs.org/@vitest/istanbul-lib-report/-/istanbul-lib-report-2.1.2.tgz",
+      "integrity": "sha512-LWCs6aDsaJIt9rK6p6dDVw2ajIpV2GOmZB/qoyDy8HlDe4xGdwg9wINzuU+NFnPrfy1shiyXI7pnQtWqpg2wAw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@vitest/istanbul-lib-coverage": "2.1.1"
+        "@vitest/istanbul-lib-coverage": "2.1.2"
       },
       "engines": {
         "node": ">=22"
@@ -3132,9 +3125,9 @@
       }
     },
     "node_modules/acorn": {
-      "version": "8.19.0",
-      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.19.0.tgz",
-      "integrity": "sha512-oJlA3XiRm7Cyk6qFD2Jn8ak9B7jSy0qy00ADO3+8dpT0LSjFihQYv4C02LFCSYJV3Q37xYwwRy5m+IpIiUzqWw==",
+      "version": "8.19.2",
+      "resolved": "https://registry.npmjs.org/acorn/-/acorn-8.19.2.tgz",
+      "integrity": "sha512-UlXz1bm+5jr58+6wbIbp2doUeFW8j+aQzLQjdP5o3jymYJ4GzQcYgqEKrMXG+4GSaQ3UB6pF6TmtxQwLmLq6gA==",
       "dev": true,
       "license": "MIT",
       "bin": {
@@ -3199,15 +3192,15 @@
       }
     },
     "node_modules/ast-v8-to-istanbul": {
-      "version": "1.0.8",
-      "resolved": "https://registry.npmjs.org/ast-v8-to-istanbul/-/ast-v8-to-istanbul-1.0.8.tgz",
-      "integrity": "sha512-lPdpagk13ANXV+HClJEpCZM7kUsl5XcvgqKzZhaj6Ve1ZFICcY2sGhAN1n1vT0tML6EclT7bfVgTxqL57Gkpow==",
+      "version": "1.1.1",
+      "resolved": "https://registry.npmjs.org/ast-v8-to-istanbul/-/ast-v8-to-istanbul-1.1.1.tgz",
+      "integrity": "sha512-QmzOa8xpnVjk2botMMjRTxzL7EpsIvZ7sViopWNNJRDrBD5M+ayjPn7zkqwlY5YF7Wrn1nBHZIhZh2AaeEPeXg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@jridgewell/trace-mapping": "^0.3.31",
         "estree-walker": "^3.0.3",
-        "js-tokens": "^10.0.0"
+        "js-tokens": "^10.0.2"
       }
     },
     "node_modules/ast-v8-to-istanbul/node_modules/estree-walker": {
@@ -3230,9 +3223,9 @@
       }
     },
     "node_modules/brace-expansion": {
-      "version": "5.1.2",
-      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.2.tgz",
-      "integrity": "sha512-ELhY3JEerIBbhgW+rh0/8glkZAaMqn1x3BAvp3yTULSEGozMK/5PT6WTdBgsdvJqwwmv7MAQNOydfYbvK1Vgfw==",
+      "version": "5.1.4",
+      "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.4.tgz",
+      "integrity": "sha512-67xbBmHsLUybwUsV3GakzDq/IcaE7bdwqj3BVasf47RkxthHS8jWUTDVydoODGiIUJbsgqDlII9SAIA83YlfHQ==",
       "license": "MIT",
       "dependencies": {
         "balanced-match": "^4.0.2"
@@ -3381,9 +3374,9 @@
       }
     },
     "node_modules/enhanced-resolve": {
-      "version": "5.27.1",
-      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.1.tgz",
-      "integrity": "sha512-QnT3ioXm47iCbUZ4yz+I04XStINU9hslvd0XuifFqp9VjkEP3tOAhmhfbRCn4W5uFlpP76XqzFh4eQ8wRGRWMQ==",
+      "version": "5.27.2",
+      "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.2.tgz",
+      "integrity": "sha512-Cpp3nuaI7ZdgEsvVP6zzk08uxrfGTSUnDwijv6PZfe8qHjcUYv5X9bJF71WTt5HwOeaeVandf9zACK4jcWroNw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -3500,13 +3493,13 @@
       }
     },
     "node_modules/eslint-import-context": {
-      "version": "0.1.9",
-      "resolved": "https://registry.npmjs.org/eslint-import-context/-/eslint-import-context-0.1.9.tgz",
-      "integrity": "sha512-K9Hb+yRaGAGUbwjhFNHvSmmkZs9+zbuoe3kFQ4V1wYjrepUFYM2dZAfNtjbbj3qsPfUfsA68Bx/ICWQMi+C8Eg==",
+      "version": "0.2.2",
+      "resolved": "https://registry.npmjs.org/eslint-import-context/-/eslint-import-context-0.2.2.tgz",
+      "integrity": "sha512-YHdR+e47b1f3Ys+MZlgZ4oF+C9R9wJ39gAM0XfIaUyA7/08TfgbxT2vdr7i3CBfsXZDL5EUuvykIKs25sgAAng==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "get-tsconfig": "^4.10.1",
+        "get-tsconfig": "^4.14.3",
         "stable-hash-x": "^0.2.0"
       },
       "engines": {
@@ -3516,28 +3509,32 @@
         "url": "https://opencollective.com/eslint-import-context"
       },
       "peerDependencies": {
+        "@typescript-eslint/utils": ">=8.0.0",
         "unrs-resolver": "^1.0.0"
       },
       "peerDependenciesMeta": {
+        "@typescript-eslint/utils": {
+          "optional": true
+        },
         "unrs-resolver": {
           "optional": true
         }
       }
     },
     "node_modules/eslint-import-resolver-typescript": {
-      "version": "4.4.5",
-      "resolved": "https://registry.npmjs.org/eslint-import-resolver-typescript/-/eslint-import-resolver-typescript-4.4.5.tgz",
-      "integrity": "sha512-nbE5XLph6TLtGYcu/U6e6ZVXyKBhbDWK5cLGk76eJ7NdZpwf1P9EFkpt1Z01mNZNrrilsAYWKH6zUkL4reoXbw==",
+      "version": "4.4.6",
+      "resolved": "https://registry.npmjs.org/eslint-import-resolver-typescript/-/eslint-import-resolver-typescript-4.4.6.tgz",
+      "integrity": "sha512-RQYEDzopHS1KBruU5uJyHp2gNCOCL9qCCGCL7w4B1WVOvjm6nVRSsy0UC5+tcBSEHlBvW7S89zOchr1bXXQWUA==",
       "dev": true,
       "license": "ISC",
       "dependencies": {
-        "debug": "^4.4.1",
-        "eslint-import-context": "^0.1.8",
-        "get-tsconfig": "^4.10.1",
+        "debug": "^4.4.3",
+        "eslint-import-context": "^0.1.9 || ^0.2.2",
+        "get-tsconfig": "^4.14.3",
         "is-bun-module": "^2.0.0",
         "stable-hash-x": "^0.2.0",
-        "tinyglobby": "^0.2.14",
-        "unrs-resolver": "^1.7.11"
+        "tinyglobby": "^0.2.17",
+        "unrs-resolver": "^1.13.0"
       },
       "engines": {
         "node": "^16.17.0 || >=18.6.0"
@@ -3620,6 +3617,31 @@
         }
       }
     },
+    "node_modules/eslint-plugin-import-x/node_modules/eslint-import-context": {
+      "version": "0.1.9",
+      "resolved": "https://registry.npmjs.org/eslint-import-context/-/eslint-import-context-0.1.9.tgz",
+      "integrity": "sha512-K9Hb+yRaGAGUbwjhFNHvSmmkZs9+zbuoe3kFQ4V1wYjrepUFYM2dZAfNtjbbj3qsPfUfsA68Bx/ICWQMi+C8Eg==",
+      "dev": true,
+      "license": "MIT",
+      "dependencies": {
+        "get-tsconfig": "^4.10.1",
+        "stable-hash-x": "^0.2.0"
+      },
+      "engines": {
+        "node": "^12.20.0 || ^14.18.0 || >=16.0.0"
+      },
+      "funding": {
+        "url": "https://opencollective.com/eslint-import-context"
+      },
+      "peerDependencies": {
+        "unrs-resolver": "^1.0.0"
+      },
+      "peerDependenciesMeta": {
+        "unrs-resolver": {
+          "optional": true
+        }
+      }
+    },
     "node_modules/eslint-plugin-n": {
       "version": "18.6.0",
       "resolved": "https://registry.npmjs.org/eslint-plugin-n/-/eslint-plugin-n-18.6.0.tgz",
@@ -3690,15 +3712,13 @@
       }
     },
     "node_modules/eslint-scope": {
-      "version": "9.1.2",
-      "resolved": "https://registry.npmjs.org/eslint-scope/-/eslint-scope-9.1.2.tgz",
-      "integrity": "sha512-xS90H51cKw0jltxmvmHy2Iai1LIqrfbw57b79w/J7MfvDfkIkFZ+kj6zC3BjtUwh150HsSSdxXZcsuv72miDFQ==",
+      "version": "9.1.3",
+      "resolved": "https://registry.npmjs.org/eslint-scope/-/eslint-scope-9.1.3.tgz",
+      "integrity": "sha512-2xcpwhZm063GTeitwFjQM9AXfCFCNVJVMbvCmNbFs1H+Q8RTx/VkH3HvfvDmDAvg3xiThSTqZ7XcTMsLsHfitQ==",
       "dev": true,
       "license": "BSD-2-Clause",
       "dependencies": {
-        "@types/esrecurse": "^4.3.1",
         "@types/estree": "^1.0.8",
-        "esrecurse": "^4.3.0",
         "estraverse": "^5.2.0"
       },
       "engines": {
@@ -3752,19 +3772,6 @@
         "node": ">=0.10"
       }
     },
-    "node_modules/esrecurse": {
-      "version": "4.3.0",
-      "resolved": "https://registry.npmjs.org/esrecurse/-/esrecurse-4.3.0.tgz",
-      "integrity": "sha512-KmfKL3b6G+RXvP8N1vr3Tq1kL/oCFgn2NYXEtqP8/L3pKapUA4G8cFVaoF3SU323CD4XypR/ffioHmkti6/Tag==",
-      "dev": true,
-      "license": "BSD-2-Clause",
-      "dependencies": {
-        "estraverse": "^5.2.0"
-      },
-      "engines": {
-        "node": ">=4.0"
-      }
-    },
     "node_modules/estraverse": {
       "version": "5.3.0",
       "resolved": "https://registry.npmjs.org/estraverse/-/estraverse-5.3.0.tgz",
@@ -3839,9 +3846,9 @@
       }
     },
     "node_modules/fast-wrap-ansi": {
-      "version": "0.2.2",
-      "resolved": "https://registry.npmjs.org/fast-wrap-ansi/-/fast-wrap-ansi-0.2.2.tgz",
-      "integrity": "sha512-7F2Fl+TjRSenLqlU3UjSH0iyqopqoZIu7eZVpEirP2g1GtWa2G/ecEmBdgz31+Mxr+ELclgg6sokpSFIQiZ02Q==",
+      "version": "0.2.4",
+      "resolved": "https://registry.npmjs.org/fast-wrap-ansi/-/fast-wrap-ansi-0.2.4.tgz",
+      "integrity": "sha512-JOeD2reFcbgF7Qz7OXH6wZ+BQUGGJYvMBjYl6wGJHhAe2sLahOawXXMYdoV37pGZnjp/RY5d5XFijOgO20CWMw==",
       "license": "MIT",
       "dependencies": {
         "fast-string-width": "^3.0.2"
@@ -3905,9 +3912,9 @@
       }
     },
     "node_modules/flatted": {
-      "version": "3.5.1",
-      "resolved": "https://registry.npmjs.org/flatted/-/flatted-3.5.1.tgz",
-      "integrity": "sha512-qzp88St5qssOkS6hnWEvsFqE6SGoQtamMc6ghNo2s2idGn3rvHl/mdmLKQr5egZeVcqHfVCXtPoY+DP0flzPTg==",
+      "version": "3.6.1",
+      "resolved": "https://registry.npmjs.org/flatted/-/flatted-3.6.1.tgz",
+      "integrity": "sha512-y+dSAAo8rcx1/R6Z3XbZkNN2bou7nx+EhemVqSpklBZdLCxJbtCG4WnuGXrDanpFht8umbN0+4BLlf8wtDoLhg==",
       "dev": true,
       "license": "ISC"
     },
@@ -3937,9 +3944,9 @@
       }
     },
     "node_modules/get-tsconfig": {
-      "version": "4.14.3",
-      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.3.tgz",
-      "integrity": "sha512-++QEw4DIY7WGoukz+/+A/8dGYPT9l9yIadnmSgZ8Rjr3YVSVDipQSO9CdnJo9ePqFqUUqh+wk9uIaoiAwsiPkA==",
+      "version": "4.14.7",
+      "resolved": "https://registry.npmjs.org/get-tsconfig/-/get-tsconfig-4.14.7.tgz",
+      "integrity": "sha512-uT5DTS9DxGH3MRSl+tqgUAeHHOG9eiJQQS6U3fWoP3W2o3qeo8EZTGXVy97+/0RGZTykasxCr2coaVs/vGsujA==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -4076,9 +4083,9 @@
       }
     },
     "node_modules/i18next": {
-      "version": "27.2.2",
-      "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.2.tgz",
-      "integrity": "sha512-1/AJgz/bpE/YL6tqekQlZAzDhkmrUBbgU8+Xon/Lwv6c5WdYuyFZ9mb86OVfR2C2XujUDT7Rz23Ydaq4l981lA==",
+      "version": "27.2.12",
+      "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.12.tgz",
+      "integrity": "sha512-4jpNA4vesbGXIvhT4Y6DjdjhrqLFGIzFdFbg5KiOtkFk33dHRcllrfb5bJHLSK2ZSOFIhfqAYZtBZJ2MaEQrnw==",
       "funding": [
         {
           "type": "individual",
@@ -4214,9 +4221,9 @@
       "license": "MIT"
     },
     "node_modules/js-yaml": {
-      "version": "5.5.0",
-      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.5.0.tgz",
-      "integrity": "sha512-paNr4LFIFPjeeSmwNYdrb8FafLLG/Cr2Af3GjbsHJ5CxIjH4r0c2emlmRdAtpPAieP1gRVzk6buBbVP5gBMGAg==",
+      "version": "5.6.0",
+      "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-5.6.0.tgz",
+      "integrity": "sha512-fF1WnlbTX3gxmLf3gjj8qXnXFVMA1E7UcYQeUhI+FwyvAVE5kxaGqJWBIqBVyyxItIGfo3wU3xRzBJxR6iSG1g==",
       "dev": true,
       "funding": [
         {
@@ -4592,9 +4599,9 @@
       }
     },
     "node_modules/lru-cache": {
-      "version": "11.5.4",
-      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.4.tgz",
-      "integrity": "sha512-B8nJCTi8JuSaDBg0tBdnImV6j5O2CXaqKfdj24ZTCFbyivN8KZ2Z+RL3aHjwJAfLutD9cNnObG4SIgW4gMufiw==",
+      "version": "11.6.0",
+      "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.6.0.tgz",
+      "integrity": "sha512-YkzBl7mf6lJnQyG73hQg/cP4ScPVne3glI5MWlBRdHawpugolNHSQE6hQQ98JhSLldiMpC0JC38DUgZsKqXrDQ==",
       "license": "BlueOak-1.0.0",
       "engines": {
         "node": "20 || >=22"
@@ -4774,9 +4781,9 @@
       "license": "MIT"
     },
     "node_modules/neostandard": {
-      "version": "0.14.1",
-      "resolved": "https://registry.npmjs.org/neostandard/-/neostandard-0.14.1.tgz",
-      "integrity": "sha512-cEGi7ADMWJRTcdsZeDXCyA1ZeJLQPBq6HP9z9CE1ysu+CJOKYt59ADG0BT6ETonuF6xNXZbMiNc8S8prYys4aQ==",
+      "version": "0.14.2",
+      "resolved": "https://registry.npmjs.org/neostandard/-/neostandard-0.14.2.tgz",
+      "integrity": "sha512-IU9ZOlUefcig4kG+42o5lisaqpIsjVvGgsWGUq3wBTvCi98rpBAo9jjcnOHqDFb6ZmbZsx9da15Ti4T7PfjmPw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
@@ -4785,7 +4792,7 @@
         "eslint-plugin-n": "^18.2.2",
         "eslint-plugin-promise": "^7.3.0",
         "find-up": "^8.0.0",
-        "globals": "^17.9.0",
+        "globals": "^17.14.0",
         "peowly": "^2.0.1",
         "typescript-eslint": "^8.56.0"
       },
@@ -5017,9 +5024,9 @@
       }
     },
     "node_modules/postcss": {
-      "version": "8.5.34",
-      "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.34.tgz",
-      "integrity": "sha512-P1Qzj0XXZjMda74C7qiVnBG90UKNbyNUAOeQRBW8X63RsIMV57gevRqjnkELdwtZ/S2/uQFksJhmwuN8xShLPw==",
+      "version": "8.5.35",
+      "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.35.tgz",
+      "integrity": "sha512-BcO2AITrmcLMT9E6ePMePF2b8zIO3bDQrwcojnCZFncJ0V5cdITS09TOST7mj1wm/lCCMPmwkYUX3kY5zdLifA==",
       "dev": true,
       "funding": [
         {
@@ -5040,7 +5047,7 @@
       "dependencies": {
         "nanoid": "^3.3.20",
         "picocolors": "^1.1.1",
-        "source-map-js": "^1.2.4"
+        "source-map-js": "^1.3.0"
       },
       "engines": {
         "node": "^10 || ^12 || >=14"
@@ -5167,14 +5174,14 @@
       }
     },
     "node_modules/rolldown": {
-      "version": "1.3.4",
-      "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.3.4.tgz",
-      "integrity": "sha512-p2rq4bfBmF0M6yaR8+A89fbkBQynZI2fxUW4G07eq9kpctAkpo7q5BZ4X4Mo4XZ7HHROu33cX9PeopUFN6u+2Q==",
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.4.0.tgz",
+      "integrity": "sha512-Ta8smLdthVphb6Zmlyv4YisqDiIYDEbBq1YredOKKeZ2BiA20iQNdXH2Ox6k8y0g+sqH3JOu46rvnaU2MmO8nQ==",
       "dev": true,
       "license": "MIT",
       "peer": true,
       "dependencies": {
-        "@oxc-project/types": "=0.160.0",
+        "@oxc-project/types": "=0.161.0",
         "@rolldown/pluginutils": "^1.0.0"
       },
       "bin": {
@@ -5184,22 +5191,22 @@
         "node": "^20.19.0 || >=22.12.0"
       },
       "optionalDependencies": {
-        "@rolldown/binding-android-arm-eabi": "1.3.4",
-        "@rolldown/binding-android-arm64": "1.3.4",
-        "@rolldown/binding-darwin-arm64": "1.3.4",
-        "@rolldown/binding-darwin-x64": "1.3.4",
-        "@rolldown/binding-freebsd-x64": "1.3.4",
-        "@rolldown/binding-linux-arm-gnueabihf": "1.3.4",
-        "@rolldown/binding-linux-arm64-gnu": "1.3.4",
-        "@rolldown/binding-linux-arm64-musl": "1.3.4",
-        "@rolldown/binding-linux-ppc64-gnu": "1.3.4",
-        "@rolldown/binding-linux-s390x-gnu": "1.3.4",
-        "@rolldown/binding-linux-x64-gnu": "1.3.4",
-        "@rolldown/binding-linux-x64-musl": "1.3.4",
-        "@rolldown/binding-openharmony-arm64": "1.3.4",
-        "@rolldown/binding-wasm32-wasi": "1.3.4",
-        "@rolldown/binding-win32-arm64-msvc": "1.3.4",
-        "@rolldown/binding-win32-x64-msvc": "1.3.4"
+        "@rolldown/binding-android-arm-eabi": "1.4.0",
+        "@rolldown/binding-android-arm64": "1.4.0",
+        "@rolldown/binding-darwin-arm64": "1.4.0",
+        "@rolldown/binding-darwin-x64": "1.4.0",
+        "@rolldown/binding-freebsd-x64": "1.4.0",
+        "@rolldown/binding-linux-arm-gnueabihf": "1.4.0",
+        "@rolldown/binding-linux-arm64-gnu": "1.4.0",
+        "@rolldown/binding-linux-arm64-musl": "1.4.0",
+        "@rolldown/binding-linux-ppc64-gnu": "1.4.0",
+        "@rolldown/binding-linux-s390x-gnu": "1.4.0",
+        "@rolldown/binding-linux-x64-gnu": "1.4.0",
+        "@rolldown/binding-linux-x64-musl": "1.4.0",
+        "@rolldown/binding-openharmony-arm64": "1.4.0",
+        "@rolldown/binding-wasm32-wasi": "1.4.0",
+        "@rolldown/binding-win32-arm64-msvc": "1.4.0",
+        "@rolldown/binding-win32-x64-msvc": "1.4.0"
       }
     },
     "node_modules/rollup": {
@@ -5272,9 +5279,9 @@
       }
     },
     "node_modules/serialize-javascript": {
-      "version": "7.1.4",
-      "resolved": "https://registry.npmjs.org/serialize-javascript/-/serialize-javascript-7.1.4.tgz",
-      "integrity": "sha512-FqlEuoTq/zRmA4Lg6aOqyH3lCHbUtCB0bmHCeFniX2GBdDqMJM3FwdvEhlE5Pim1dlt2FfBdVPmUNNiGhhKqpw==",
+      "version": "7.1.5",
+      "resolved": "https://registry.npmjs.org/serialize-javascript/-/serialize-javascript-7.1.5.tgz",
+      "integrity": "sha512-8YxzXvpSvNitephSjF3hUd6xaNJJx8IPXFldxorGn38OqGkRzzSjtzoa2R5BD54jZrZ7kIb3df+oeOzWXEQ+bw==",
       "dev": true,
       "license": "BSD-3-Clause",
       "engines": {
@@ -5388,9 +5395,9 @@
       }
     },
     "node_modules/tapable": {
-      "version": "2.3.4",
-      "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.4.tgz",
-      "integrity": "sha512-NHFiWnAbMJxNNpBwiO7jJVGDuqMxT9/oV8v57RR+fgBQShkJil5inGD8/xWy0hjLyHQyX1tu27QANhlz3KBqCg==",
+      "version": "2.3.6",
+      "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.6.tgz",
+      "integrity": "sha512-PLvwBVHOkT+I3o03s88ZTNf9xid1+7kS5qGKxIXUsC8iEfpmvRYCzptLiajDcpbS8tVmMUlAFQk9NdgF1UUQWA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5455,9 +5462,9 @@
       }
     },
     "node_modules/tinyexec": {
-      "version": "1.4.0",
-      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.4.0.tgz",
-      "integrity": "sha512-PV6lIcJQh57aFeJDwx16JNHmgFRh5xguzallrDW1qe8nAghYgr5MKz2K5k7wEyV/ygZhdnIAP8+HZSarHPBCsg==",
+      "version": "1.5.1",
+      "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.5.1.tgz",
+      "integrity": "sha512-ncVVchJeBcLMSNzA59tp8kx2Z6KYoQxMexzwWxBAA5NctPBN2iJxAlfRAgIGAnnTCevY3MPO0MA2aPE070LYfw==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5482,9 +5489,9 @@
       }
     },
     "node_modules/tinyrainbow": {
-      "version": "3.2.0",
-      "resolved": "https://registry.npmjs.org/tinyrainbow/-/tinyrainbow-3.2.0.tgz",
-      "integrity": "sha512-LgO3D9yZJjApUiuUfl9iFAwrtaX4+lok3wJIqttGoKCHlWUqHqbQpnxCf82L8FjgKsh4iGo78hqJwgL8F6To2A==",
+      "version": "3.2.1",
+      "resolved": "https://registry.npmjs.org/tinyrainbow/-/tinyrainbow-3.2.1.tgz",
+      "integrity": "sha512-r3yUlyWK2Y942xGPwo7OOb0Qsb6/XtFfcyZxbCbvHjhg5BsyjbWwaWIrubnOprzT22aJQo5JgC4ChRlg6AscgA==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5556,16 +5563,16 @@
       }
     },
     "node_modules/typescript-eslint": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/typescript-eslint/-/typescript-eslint-8.74.0.tgz",
-      "integrity": "sha512-OsWQlsedt1ZpZXfZZMNK3m4SoQONFFcy4h/uRznsCeRfVuEic3gh4KGUs2pJJ5o0Jj0Jr7keUHQGN1Ns9aDw7Q==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/typescript-eslint/-/typescript-eslint-8.75.0.tgz",
+      "integrity": "sha512-78XFXqlBBqxVTIeaGGx4bRah1MR7c+QOofHwMYbb7stqu81k1ZN05e9/jF6LocJO79iYbh8omJieVyybXbYmzQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/eslint-plugin": "8.74.0",
-        "@typescript-eslint/parser": "8.74.0",
-        "@typescript-eslint/typescript-estree": "8.74.0",
-        "@typescript-eslint/utils": "8.74.0"
+        "@typescript-eslint/eslint-plugin": "8.75.0",
+        "@typescript-eslint/parser": "8.75.0",
+        "@typescript-eslint/typescript-estree": "8.75.0",
+        "@typescript-eslint/utils": "8.75.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -5580,17 +5587,17 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/eslint-plugin": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-8.74.0.tgz",
-      "integrity": "sha512-z3KXk1+Vm+d82ZRplOoC89ho4Rf1da5ju6sx8//92GnN532U62DGPjECXkkVqtYzIv0zoJlpO39SX2Z9tk6LVw==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/eslint-plugin/-/eslint-plugin-8.75.0.tgz",
+      "integrity": "sha512-v5P+L8ewNJEfnuJ7wxiSeBGsMc+iExY2nqAk5Yc57VPWBtZTh6PpNvnUlZ+KqqeWGPKjOe6S+aHkZVePCzrA/Q==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
         "@eslint-community/regexpp": "^4.12.2",
-        "@typescript-eslint/scope-manager": "8.74.0",
-        "@typescript-eslint/type-utils": "8.74.0",
-        "@typescript-eslint/utils": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/scope-manager": "8.75.0",
+        "@typescript-eslint/type-utils": "8.75.0",
+        "@typescript-eslint/utils": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "ignore": "^7.0.5",
         "natural-compare": "^1.4.0",
         "ts-api-utils": "^2.5.0"
@@ -5603,22 +5610,22 @@
         "url": "https://opencollective.com/typescript-eslint"
       },
       "peerDependencies": {
-        "@typescript-eslint/parser": "^8.74.0",
+        "@typescript-eslint/parser": "^8.75.0",
         "eslint": "^8.57.0 || ^9.0.0 || ^10.0.0",
         "typescript": ">=4.8.4 <6.1.0"
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/parser": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.74.0.tgz",
-      "integrity": "sha512-ecr8AYdig7avVkxaHdQvxHnIJ/mOyliO4Gv/uWF8q69vBew/z3sexqBwHUZX5Vql+Ns0w4sH6gBLkICGbOvJkA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-8.75.0.tgz",
+      "integrity": "sha512-mhMAw99nJSrdPR+UWSy7UDvBGpfMGE9hPujCEY1vmYKj4QHos5numYOkRn+5qRmHyKX5LVjBtHVNZZNU+rmHJQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/scope-manager": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/typescript-estree": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/scope-manager": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/typescript-estree": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -5634,14 +5641,14 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/project-service": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.74.0.tgz",
-      "integrity": "sha512-z/mymuE+JlEeSFIv3Mo70EvgG1Zz74Hl0IDfExfXutARAP834bt+MppTD7mVAwmZO0GdxdOAi0jbTam749eH6g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/project-service/-/project-service-8.75.0.tgz",
+      "integrity": "sha512-3D9zcinMobQCS9X/hdSJORXEgdzG57172peZak1I3bJiHQaZqBFyhDWdf+oUUcnOtytrL/vCZGUqGF40QsfEIQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/tsconfig-utils": "^8.74.0",
-        "@typescript-eslint/types": "^8.74.0",
+        "@typescript-eslint/tsconfig-utils": "^8.75.0",
+        "@typescript-eslint/types": "^8.75.0",
         "debug": "^4.4.3"
       },
       "engines": {
@@ -5656,14 +5663,14 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/scope-manager": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.74.0.tgz",
-      "integrity": "sha512-kpOdpu4CpWN5U38ox3f727DwWRBtUAVhyUJtqTBYe5gf2wYoxac7PgKP14txrxN7ICVtcjlLdzjqfRgpSnDKvQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/scope-manager/-/scope-manager-8.75.0.tgz",
+      "integrity": "sha512-c3F79eSLeoPUA1fHaazW9yaGGWms685tI776J97YYaQhcf+k5FggeOeQdc8TAkXixsSOMSbwFkCzCG21Dc/xeg==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0"
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0"
       },
       "engines": {
         "node": "^18.18.0 || ^20.9.0 || >=21.1.0"
@@ -5674,9 +5681,9 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/tsconfig-utils": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.74.0.tgz",
-      "integrity": "sha512-p07wAuaS6BjCYgOSXKJi4YhvTnAf7fiG37e9THcpnYaQEt2QiTTYZWKwUFNgeRiywiMudazhzgddAirZ0GgHtQ==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/tsconfig-utils/-/tsconfig-utils-8.75.0.tgz",
+      "integrity": "sha512-e5qNxB9FM2WS11K68FG6wG8IOqu7chP+UF8a9iRE3qqUCn3xyJfTYtwV9UGkkjeYnIfRRhEKgAKLUuEJw/Wb5A==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5691,9 +5698,9 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/types": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.74.0.tgz",
-      "integrity": "sha512-MpnMrJCVNpP1iVL8NiHkQZgQqIMBH5ewDGUPBh1pqQXwFtMFjsl1M03QcYPXmv6stCKEiF0PN7CGbU1ZbXFzEA==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/types/-/types-8.75.0.tgz",
+      "integrity": "sha512-bDZr54iF5Mv8+sgb4bMmR/mnEDW2MC8Ge0ZtCTWyHNOtNgYWrV4QzJsw6/pTXmpduX6TSKKExuX/ylh4rFIePg==",
       "dev": true,
       "license": "MIT",
       "engines": {
@@ -5705,16 +5712,16 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/typescript-estree": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.74.0.tgz",
-      "integrity": "sha512-wL348k6l92DNG+kPP5rVpKwNBoz7a3xRZy3TPKc1uymQttd7u7gcMv3eENmcuh4CjC4mO3FTM0DYstFXMyDLuw==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/typescript-estree/-/typescript-estree-8.75.0.tgz",
+      "integrity": "sha512-/YV664D7yeU8cQDrEFZTBJQYJVHcCBS1KF5SvpxBdrLlSxC1Y/UYFZ63sg5EvsKa4ttmyVtWJ6esDn0oiShwiw==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/project-service": "8.74.0",
-        "@typescript-eslint/tsconfig-utils": "8.74.0",
-        "@typescript-eslint/types": "8.74.0",
-        "@typescript-eslint/visitor-keys": "8.74.0",
+        "@typescript-eslint/project-service": "8.75.0",
+        "@typescript-eslint/tsconfig-utils": "8.75.0",
+        "@typescript-eslint/types": "8.75.0",
+        "@typescript-eslint/visitor-keys": "8.75.0",
         "debug": "^4.4.3",
         "minimatch": "^11.0.1",
         "semver": "^7.7.3",
@@ -5739,13 +5746,13 @@
       }
     },
     "node_modules/typescript-eslint/node_modules/@typescript-eslint/visitor-keys": {
-      "version": "8.74.0",
-      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.74.0.tgz",
-      "integrity": "sha512-XSZmOtMUbWCBIM+2BK134FyMFxmll1mW2mPLk/PSwYQYzGIPMgJAqL929U4qXVizLv7Xq5b7r41/o7Ombuwk0g==",
+      "version": "8.75.0",
+      "resolved": "https://registry.npmjs.org/@typescript-eslint/visitor-keys/-/visitor-keys-8.75.0.tgz",
+      "integrity": "sha512-uuz/zMKujKQzgU4k5ehS/H85l1tWgRq6W4Lk2YsQqPeNwM4YuiP1ri/jlhow3UZvGOdbVuphzKLojMml5YTEJQ==",
       "dev": true,
       "license": "MIT",
       "dependencies": {
-        "@typescript-eslint/types": "8.74.0",
+        "@typescript-eslint/types": "8.75.0",
         "eslint-visitor-keys": "^5.0.0"
       },
       "engines": {
@@ -5911,9 +5918,9 @@
       }
     },
     "node_modules/vite": {
-      "version": "8.4.1",
-      "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.1.tgz",
-      "integrity": "sha512-2bl8n3+GkKBKQQR8CZC+t+3NvjWCBNh9S0Dbfu7hr7+Jjeg71jcZk7uKF6mo8GZXjIws+Nl6jhvAfHUO320VuQ==",
+      "version": "8.4.2",
+      "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.2.tgz",
+      "integrity": "sha512-d4dCHvfwICKgIMhjM/z7jeDck0b8i/Wx+gXXKNPeJ/kWiwssd8b0euHVSV1AXPJfnT/WcTIaxsueWBemexUpzw==",
       "dev": true,
       "license": "MIT",
       "peer": true,
@@ -5921,7 +5928,7 @@
         "lightningcss": "^1.33.0",
         "picomatch": "^4.0.7",
         "postcss": "^8.5.34",
-        "rolldown": "~1.3.4",
+        "rolldown": "~1.4.0",
         "tinyglobby": "^0.2.17"
       },
       "bin": {
@@ -5939,7 +5946,7 @@
       },
       "peerDependencies": {
         "@types/node": "^20.19.0 || >=22.12.0",
-        "@vitejs/devtools": "^0.7.1 || ^0.8.0",
+        "@vitejs/devtools": "^0.7.1 || ^0.8.0 || ^0.9.0",
         "esbuild": "^0.27.0 || ^0.28.0",
         "jiti": ">=1.21.0",
         "less": "^4.0.0",
diff --git a/pkgs/by-name/i1/i18next-cli/package.nix b/pkgs/by-name/i1/i18next-cli/package.nix
index bfa8828e82fd..7f486b3198da 100644
--- a/pkgs/by-name/i1/i18next-cli/package.nix
+++ b/pkgs/by-name/i1/i18next-cli/package.nix
@@ -6,13 +6,13 @@
 }:
 buildNpmPackage rec {
   pname = "i18next-cli";
-  version = "1.96.1";
+  version = "1.98.0";
 
   src = fetchFromGitHub {
     owner = "i18next";
     repo = "i18next-cli";
     tag = "v${version}";
-    hash = "sha256-E1cDH4FP6qpTGeV1I1IhTYxk1LZRzm/gAE93juV5KX0=";
+    hash = "sha256-ucLXZl7QoySXT4TIhiO/w6+kIIBRvKRN4n1RVK2wFyw=";
   };
 
   # NOTE: Generating lock-file
@@ -21,7 +21,7 @@ buildNpmPackage rec {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-neDZzMi6OBUhlm7BbkPW6wgoCHkdEvm0IjoCTyzBP9E=";
+  npmDepsHash = "sha256-3JkqGx8WHuqrWXNQcIFw/upEmdXvo4Nm8H3ENAIbYGQ=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--generate-lockfile" ];
