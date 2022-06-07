From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow specific changes to the default environment and not the specialised ones
Date: Tue, 07 Jun 2022 13:58:03 +0000
Message-ID: <176712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176712
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Specialisations don't allow specific code to the default (= not specialised environment). If you need a certain setup for the default environment, it's complicated. However @infinisil found a way to make it work with the current code but it's not a clean way to proceed, making a new file with the following code and add it to `imports`:
```
{ lib, config, ... }: {
  config = lib.mkIf (config.specialisation != {}) {
    # Config that should only apply to the default system, not the specialised ones
  };
}
```

I link the issue https://github.com/NixOS/nixpkgs/issues/146641 too, one may want to make a specialisation the default one because we currently can't make the default environment specific changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176712
