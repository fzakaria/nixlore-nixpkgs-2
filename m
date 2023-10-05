From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing fails to delete old folders
Date: Thu, 05 Oct 2023 20:52:16 +0000
Message-ID: <259256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259256
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
if a folder is a substring of another folder, we don't delete it even if we have overrideFolders and the substring id got removed from the config.

### Steps To Reproduce
Steps to reproduce the behavior:
1. define a folder with id "xxx"
2. define a folder with id "yyyzzzxxx";
3. remove folder with id "xxx" from config
4. it never gets removed

### Expected behavior
folder "xxx" should have been removed after removing it from config

### Notify maintainers
@doronbehar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259256
