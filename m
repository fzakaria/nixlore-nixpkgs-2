From: "cueaz" <cueaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nnn: unable to get mime type strings on macOS
Date: Fri, 14 Jul 2023 15:53:10 +0000
Message-ID: <243503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243503
X-GitHub-Login: cueaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The macOS default `file` command uses `-I` to show the mime type, while the Nix-provided one uses `-i`.
By default, `nnn` tries to use the `-I` switch on the macOS environment.
However, the `nnn` package calls the `file` command from Nixpkgs, not the OS default one.

https://github.com/NixOS/nixpkgs/blob/88c4aa0c1e364a1e6593ace8c46c997754fa70ca/pkgs/applications/file-managers/nnn/default.nix#L58

One possible solution is to patch `nnn` to use the `-i` switch even on the macOS environment.
```patch
diff --git a/src/nnn.c b/src/nnn.c
index 653919f3..a2ed27ed 100644
--- a/src/nnn.c
+++ b/src/nnn.c
@@ -507,9 +507,7 @@ alignas(max_align_t) static char g_pipepath[TMP_LEN_MAX];
 static runstate g_state;

 /* Options to identify file MIME */
-#if defined(__APPLE__)
-#define FILE_MIME_OPTS "-bIL"
-#elif !defined(__sun) /* no MIME option for 'file' */
+#if !defined(__sun) /* no MIME option for 'file' */
 #define FILE_MIME_OPTS "-biL"
 #endif

```
### Steps To Reproduce
Steps to reproduce the behavior:
1.  Open `nnn` on macOS
2. Press `f` (show stats) on any file
3. `file: invalid option -- I`

### Expected behavior
The mime type should appear without any error.

### Notify maintainers
@jfrankenau @Br1ght0ne @sikmir

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - channels(jaeuk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243503
