From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot enable Nextcloud notify push daemon
Date: Sat, 01 Apr 2023 18:46:47 +0000
Message-ID: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling `services.nextcloud.notify_push.enable` fails with:
```
Starting Push daemon for Nextcloud clients...
Error: php_literal_parser::unexpected_token
 × Error while parsing nextcloud config.php
 ╰─▶ Error while parsing '/var/lib/nextcloud/config/override.config.php':
     No valid token found, expected one of boolean literal, integer literal,
     float literal, string literal, 'null', 'array' or '['
   ╭─[18:1]
 18 │
 19 │   'dbpassword' => nix_read_secret(
   ·                   ┬
   ·                   ╰── Expected boolean literal, integer literal, float literal, string literal, 'null', 'array' or '['
 20 │   "/srv/nextcloud/secrets/db-password"
   ╰────
nextcloud-notify_push.service: Main process exited, code=exited, status=1/FAILURE
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure and enable Nextcloud
2. Enable `services.nextcloud.notify_push.enable`

### Expected behavior
The notify_push service starts.

### Notify maintainers

@ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224258
