From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutableUsers=false and root.hashedPassword is set, yet nixos-install prompts for password:
Date: Wed, 19 Aug 2020 00:08:58 +0000
Message-ID: <95778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95778
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

From my `configuration.nix`:
```
{
    users.users."root".hashedPassword = "redacted";

    security.sudo.wheelNeedsPassword = false;
    users.mutableUsers = false;
}
```

Yet:
```
$ nixos-install ...

setting root password...
New password: 

```

For what it's worth, an activation script failed, but that shouldn't matter.

This is on top of `eac5ef8aa9c0ddd948b20e83d9d7b37cd0132a81` (current `nixos-unstable-small`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95778
