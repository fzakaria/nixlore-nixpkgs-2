From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice has implicit dependencies on grep, sed and coreutils
Date: Tue, 28 Dec 2021 21:57:48 +0000
Message-ID: <152506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152506
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
$ git log --format=%H -1
eaeea6e9337b93d2acb7c2aa27e3f4617408375a
$ nix-build -A libreoffice
/nix/store/g33sl8d7ja46skl3515rwjwcwp5jz3fy-libreoffice-7.1.8.1
$ ./result/bin/libreoffice --help > /dev/null
$ /usr/bin/env -i ./result/bin/libreoffice --help > /dev/null
./result/bin/libreoffice: line 5: uname: command not found
./result/bin/libreoffice: line 5: grep: command not found
./result/bin/libreoffice: line 28: basename: command not found
./result/bin/libreoffice: line 28: /nix/store/h76ql0ka27mdlfs5rv4jfz5wvbwvskp9-libreoffice-7.1.8.1/bin/: Is a directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152506
