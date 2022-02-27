From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bird2: permission denined on reload
Date: Sun, 27 Feb 2022 07:58:41 +0000
Message-ID: <162054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162054
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Reloading bird2.service fails due to permission denied when connecting to control socket.
### Steps To Reproduce
1. enable services.bird2
2. systemctl reload bird2
3. reload failed, permission denied show up in the log

or just run bird.tests with this patch applied
```
diff --git a/nixos/tests/bird.nix b/nixos/tests/bird.nix
index befcf4fb8ac..822a7caea9b 100644
--- a/nixos/tests/bird.nix
+++ b/nixos/tests/bird.nix
@@ -110,6 +110,7 @@ makeTest {

     host1.wait_for_unit("bird2.service")
     host2.wait_for_unit("bird2.service")
+    host1.succeed("systemctl reload bird2.service")

     with subtest("Waiting for advertised IPv4 routes"):
       host1.wait_until_succeeds("ip --json r | jq -e 'map(select(.dst == \"10.10.0.2\")) | any'"
```
### Expected behavior
service reloads successfully

### Additional context
This seems to be a regression introduced by https://github.com/NixOS/nixpkgs/pull/161193
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162054
