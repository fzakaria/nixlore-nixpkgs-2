From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud (23+) config is broken when using objectstore because of a missing comma
Date: Tue, 14 Jun 2022 21:22:34 +0000
Message-ID: <177683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177683
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a missing comma at the end of this line:
https://github.com/NixOS/nixpkgs/blob/9ff91ce2e4c5d70551d4c8fd8830931c6c6b26b8/nixos/modules/services/web-apps/nextcloud.nix#L736

Because the opbjectstore config in injected after this line, It make the config parsing fails with this error:
```
Jun 13 10:30:48 nixos nextcloud-setup-start[2012374]: ParseError: syntax error, unexpected single-quoted string "objectstore", expecting "]" in /nix/store/7jvy28bxljxjc2xdy1zzf6xq0dd20xcj-nextcloud-config.php:39
```

Happen on Nixos 22.05 with nextcloud 24

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177683
