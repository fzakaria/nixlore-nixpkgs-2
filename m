From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firejail default whitelist .nix-profile
Date: Thu, 28 Apr 2022 14:32:22 +0000
Message-ID: <170784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170784
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running a application with firejail should just work with `firejail chromium` but it doesn't on NixOS. It fails with:
```
Error: no suitable chromium executable found
```

This is because `chromium` is a symlink in 
```
$ which chromium
/home/onny/.nix-profile/bin/chromium
```

This can be fixed by whitelisting this directory, so this command works:
```
$ firejail --whitelist=/home/onny/.nix-profile chromium
``` 

It is really not easy to figure this out. Would it be better to whitelist this directory by default?

@raskin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170784
