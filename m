From: "jamesla" <jamesla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parallels-guest.nix clipboard intermittently broken
Date: Mon, 24 Jul 2023 23:09:59 +0000
Message-ID: <245259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245259
X-GitHub-Login: jamesla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Two copies of parallels clipboard manager daemon `prlcp` are started when installing parallels guest tools via the following:

```nix
hardware.parallels = {
  enable = true;
};
```

This creates a race condition with the clipboard which is both slow and non-performant as well as sometimes not copying or pasting and requiring you to hit copy or paste twice.

Temporary workaround appears to be:

```
ps -A | grep prlcp
kill %id of second prlcp%
```

I am unsure how to resolve in the nix package so posting it here.

I've also reproduced this on a seperate fresh machine that has nothing installed but nixos and prltools.`

Duplicate processes here:

![image](https://github.com/NixOS/nixpkgs/assets/5243178/d0a8dced-cb32-4dbe-9a52-936efb46e8e4)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245259
