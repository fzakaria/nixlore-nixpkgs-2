From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qtbase depends on Python3
Date: Sat, 15 Apr 2023 17:35:27 +0000
Message-ID: <226312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A dependency we'll all be better of without:

```
$ nix why-depends --all --precise .\#qt6.qtbase .\#python3
/nix/store/d8g1cqiy0v21kshgjdgrydjzkwmigplg-qtbase-6.4.3
└───libexec/qt-testrunner.py: …#!/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.# C…
    mkspecs/features/uikit/devices.py: …#!/nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.# C…
    → /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10
```

### Expected behavior

No python3 dependency.

### Notify maintainers

@milahu @nickcao @LunNova

### Ideas

Put these files in `$dev` output? Add a `$bin` output, like `qt5.qtbase`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226312
