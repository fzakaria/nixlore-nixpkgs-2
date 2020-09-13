From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Shell programming hygiene
Date: Sun, 13 Sep 2020 05:12:55 +0000
Message-ID: <97884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97884
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was brought about because of https://github.com/VSCodium/vscodium/issues/501.

Previously:
```
applications/editors/vscode on  master [⇣!] 
❯ ./update.sh                                                                                              
[87.6 MiB DL]
path is '/nix/store/1fvwx7p6bi34aafqwm32a184dj97s4rf-stable'
[91.0 MiB DL]
path is '/nix/store/yqdd15w09hzvw5galfkrnmyf084lyxzb-stable'
[93.0 MiB DL]
path is '/nix/store/wr4g4lhhlfqdbwsblsnlpaf8sc79g5vd-VSCodium-linux-x64-1.49.0.tar.gz'
[0.0 MiB DL]
error: unable to download 'https://github.com/VSCodium/vscodium/releases/download/1.49.0/VSCodium-darwin-1.49.0.zip': HTTP error 404

applications/editors/vscode on  master [⇣!] took 1m35s 
❯ echo $?    
0
```

And after this PR:
```
applications/editors/vscode on  master [⇣!] 
❯ ./update.sh                                                                                              
[87.6 MiB DL]
path is '/nix/store/1fvwx7p6bi34aafqwm32a184dj97s4rf-stable'
[91.0 MiB DL]
path is '/nix/store/yqdd15w09hzvw5galfkrnmyf084lyxzb-stable'
[93.0 MiB DL]
path is '/nix/store/wr4g4lhhlfqdbwsblsnlpaf8sc79g5vd-VSCodium-linux-x64-1.49.0.tar.gz'
[0.0 MiB DL]
error: unable to download 'https://github.com/VSCodium/vscodium/releases/download/1.49.0/VSCodium-darwin-1.49.0.zip': HTTP error 404

applications/editors/vscode on  master [⇣!] took 1m35s 
❯ echo $?    
1
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97884
base-commit: 037b8aefefc3439acaa29734c5a6360c1e8d2cbf
