From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature Request] systemd config check
Date: Mon, 16 Jan 2023 08:06:44 +0000
Message-ID: <211048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211048
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I find there are bad systemd configs inside the nixpkgs repo,  the first issue I found is https://github.com/NixOS/nixpkgs/pull/211044,  and after this fixed, I tried to search all similar errors in the repo, and I did found some:

```
$ rg 'type = "oneshot";' -C 3
nixos/tests/firejail.nix
27-      };
28-
29-      unitConfig = {
30:        type = "oneshot";
31-        RemainAfterExit = true;
32-        user = "alice";
33-      };

nixos/tests/pam/pam-oath-login.nix
43-        wantedBy = [ "default.target" ];
44-        before = [ "default.target" ];
45-        unitConfig = {
46:          type = "oneshot";
47-          RemainAfterExit = true;
48-        };
49-        script = ''

nixos/tests/wmderland.nix
17-        HOME = "/home/alice";
18-      };
19-      unitConfig = {
20:        type = "oneshot";
21-        RemainAfterExit = true;
22-        user = "alice";
23-      };
```

I think it will be better for us to have some checking steps for the systemd configuration.  There are at least two ways we can archive this goal:

1. provide more detailed type definitions for systemd modules, so that we can find these issue at eval time.
2. reuse systemd's configuration checking logic, so that we can find bugs at build time.  (but this solution requires less works).

Waiting for some PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211048
