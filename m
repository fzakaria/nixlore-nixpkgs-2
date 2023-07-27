From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/grub: Add submenu for each generation with specialisation
Date: Thu, 27 Jul 2023 13:46:47 +0000
Message-ID: <245739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245739
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR there was no way to access (boot into) specialisation of previous generations from grub, even tho they are there.

This PR will add grub submenu for each generation if the generation has any specialisation. Which will allow you to boot into them.

Example with 2 current specialisation, generation 4 having 2 specialisation and generation 3 having only 1.

Grub menu before:
```
NixOS - Default
NixOS - (Specialisation 1 - date - version)
NixOS - (Specialisation 2 - date - version)
NixOS - All configurations:
+  NixOS - Configuration 4 (date - version)
+  NixOS - Configuration 3 (date - version)
+  NixOS - Configuration 2 (date - version)
+  NixOS - Configuration 1 (date - version)
```

Now:
```

NixOS - Default
NixOS - (Specialisation 1 - date - version)
NixOS - (Specialisation 2 - date - version)
NixOS - All configurations:
+  > NixOS - Configuration 4 (date - version)
+  +  NixOS - Configuration 4 - Default (date - version)
+  +  NixOS - Configuration 4 (Specialisation 1 - date - version)
+  +  NixOS - Configuration 4 (Specialisation 2 - date - version)
+  > NixOS - Configuration 3 (date - version)
+  +  NixOS - Configuration 3 - Default (date - version)
+  +  NixOS - Configuration 3 (Specialisation 1 - date - version)
+  NixOS - Configuration 2
+  NixOS - Configuration 1
```

Note: symbol `+` in the example means that the entry is inside submenu that is the first one above with one less `+`
symbol `>` is used for the user to indicate that the entry is submenu.

Fixes #247507

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245739
base-commit: 8bccf2aacd2cff75be189b37fa314144e8bd6c54
