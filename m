From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 13:49:29 +0000
Message-ID: <110473.c765409766@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-765409766
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes What is the case where /mnt won't exist? that requires this patch. I'll try to upstream it, but I'll need justification.

```diff
diff --git a/src/cmd/create.go b/src/cmd/create.go
index 74e90b1..f977234 100644
--- a/src/cmd/create.go
+++ b/src/cmd/create.go
@@ -318,13 +318,15 @@ func createContainer(container, image, release string, showCommandToEnter bool)
  var mntLink []string
  var mntMount []string

- mntPath, _ := filepath.EvalSymlinks("/mnt")
- if mntPath == "/var/mnt" {
-   logrus.Debug("/mnt is a symbolic link to /var/mnt")
-   mntLink = []string{"--mnt-link"}
- } else {
-   mntMount = []string{"--volume", "/mnt:/mnt:rslave"}
- }
+ if utils.PathExists("/mnt") {
+    mntPath, _ := filepath.EvalSymlinks("/mnt")
+    if mntPath == "/var/mnt" {
+      logrus.Debug("/mnt is a symbolic link to /var/mnt")
+      mntLink = []string{"--mnt-link"}
+    } else {
+      mntMount = []string{"--volume", "/mnt:/mnt:rslave"}
+    }
+  }

  var runMediaMount []string

```
