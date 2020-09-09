From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chronyd doesn't own state directory.
Date: Wed, 09 Sep 2020 15:02:21 +0000
Message-ID: <97546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97546
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

chronyd does not own it's state directory and regularly produces the following error:

```
Could not open temporary driftfile /var/lib/chrony/chrony.drift.tmp for writing
```

**To Reproduce**

```nix
services.chrony.enable = true;
```

**Expected behavior**

chronyd can write the files it needs.

**Additional context**

This appears to be because it uses the systemd `StateDirectory` option which sets the owner to the `User` and `Group` of the unit. However chronyd runs as root before changing user itself. This results in chronyd not being able to access the directory.

If possible chronyd could be started as the `chrony` user or we can rely on tmpfiles to create the directory and remove the `StateDirectory` option from the service config.

**Notify maintainers**

* Maintainer: @thoughtpolice
* Author: @flokli https://github.com/NixOS/nixpkgs/commit/f25a301a0a98a96b54b1a221c2dd410a3b32c4f1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97546
