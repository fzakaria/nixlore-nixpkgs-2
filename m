From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] manual: nginx: Mention ProtectHome in release notes. See #85567
Date: Sun, 08 Nov 2020 16:09:28 +0000
Message-ID: <103147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103147
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/85567#pullrequestreview-525820684.

With the upgrade to 20.09, trying to set

```nix
{
  services.nginx = {
    enable = true;
    virtualHosts."example.com".root = "/home/niklas/web"; # Requires `chmod o+x /home/niklas`.
  };
}
```

I got permission errors in nginx logs:

```
[error] ...: *2 "/home/niklas/web/index.html" is forbidden (13: Permission denied), ...
```

and in strace:

```
stat("/home/niklas/web/index.html", 0x7ffc40253550) = -1 EACCES (Permission denied)
```

despite my file system permissions being set up correctly.

`sudo -u nginx stat /home/niklas/web/index.html` completed successfully.

Eventually I found that this is because of the new `ProtectHome = mkDefault true;` systemd sandboxing option introduced in https://github.com/NixOS/nixpkgs/blob/29cb4d04d0dd6d8fb5d0c896fd325bf06729092e/nixos/modules/services/web-servers/nginx/default.nix#L725

(PR #85567).

---

This changelog update makes the user aware of this. It needs to be backported to 20.09.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103147
base-commit: b1bd4c09ad8558fa508e4204e8a881d07e62787b
