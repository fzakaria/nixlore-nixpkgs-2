From: "Santiago Fraire" <santiwilly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: update darwin.linux-builder
Date: Sun, 23 Jul 2023 09:43:13 +0000
Message-ID: <245004.patch.fed57ba418ce@nixpkgs.nixlore.dev>
In-Reply-To: <245004@nixpkgs.nixlore.dev>
References: <245004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245004/commits/fed57ba418cef243a8dc59522f1b26bb6caaee14
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../special/darwin-builder.section.md         | 59 +++++++++++++++----
 1 file changed, 46 insertions(+), 13 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index 13d01a0e3af8..3d8bac5acada 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -4,7 +4,7 @@
 
 This requires macOS version 12.4 or later.
 
-The builder runs on host port 31022 by default.
+The builder runs on host port `31022` by default.
 You can change it by overriding `virtualisation.darwin-builder.hostPort`.
 See the [example](#sec-darwin-builder-example-flake).
 
@@ -21,15 +21,16 @@ To launch the builder, run the following flake:
 $ nix run nixpkgs#darwin.linux-builder
 ```
 
-That will prompt you to enter your `sudo` password:
+The script will first prompt you to enter your host `sudo` password:
 
 ```
 + sudo --reset-timestamp /nix/store/…-install-credentials.sh ./keys
 Password:
 ```
 
-… so that it can install a private key used to `ssh` into the build server.
-After that the script will launch the virtual machine and automatically log you
+… to install a private key used to `ssh` into the build server.
+
+After that, the virtual machine will be launched and you will be automatically logged
 in as the `builder` user:
 
 ```
@@ -45,10 +46,39 @@ nixos login: builder (automatic login)
 
 > Note: When you need to stop the VM, run `shutdown now` as the `builder` user.
 
+Because the builder is not running by default on port 22, you will also need to create a new file at `/etc/ssh/ssh_config.d/100-linux-builder.conf`:
+
+```
+Host linux-builder
+  Hostname localhost
+  HostKeyAlias linux-builder
+  Port 31022
+```
+
+… and then restart your Nix daemon to apply the change:
+
+```ShellSession
+$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
+```
+
+Your host user should belong to the group `nixbld`:
+
+```ShellSession
+$ sudo dseditgroup -o edit -a $(whoami) -t user nixbld
+```
+
+To test that the builder is working run (you'll have to run it as sudo):
+
+```ShellSession
+$ sudo nix store ping --store ssh-ng://builder@linux-builder
+```
+
+## Delegating builds to the remote builder {#delegating-builds}
+
 To delegate builds to the remote builder, add the following options to your
 `nix.conf` file:
 
-```
+```conf
 # - Replace ${ARCH} with either aarch64 or x86_64 to match your host machine
 # - Replace ${MAX_JOBS} with the maximum number of builds (pick 4 if you're not sure)
 builders = ssh-ng://builder@linux-builder ${ARCH}-linux /etc/nix/builder_ed25519 ${MAX_JOBS} - - - c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUpCV2N4Yi9CbGFxdDFhdU90RStGOFFVV3JVb3RpQzVxQkorVXVFV2RWQ2Igcm9vdEBuaXhvcwo=
@@ -57,19 +87,22 @@ builders = ssh-ng://builder@linux-builder ${ARCH}-linux /etc/nix/builder_ed25519
 builders-use-substitutes = true
 ```
 
-To allow Nix to connect to a builder not running on port 22, you will also need to create a new file at `/etc/ssh/ssh_config.d/100-linux-builder.conf`:
+… and you are ready to use it.
 
-```
-Host linux-builder
-  Hostname localhost
-  HostKeyAlias linux-builder
-  Port 31022
+In order to build a flake with the builder, you can
+use something like:
+
+
+
+```ShellSession
+$ nix build --system x86_64-linux --max-jobs 0 .#YOUR_PACKAGE --json
 ```
 
-… and then restart your Nix daemon to apply the change:
+… we attach the `--json` flag in order to retrieve the output.
+Which can be used to copy the result from the builder to your host's nix store.
 
 ```ShellSession
-$ sudo launchctl kickstart -k system/org.nixos.nix-daemon
+nix copy --from ssh-ng://builder@linux-builder OUTPUT
 ```
 
 ## Example flake usage {#sec-darwin-builder-example-flake}
