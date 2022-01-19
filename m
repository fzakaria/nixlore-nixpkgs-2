From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bookstack: all secrets are replaced by app_key
Date: Wed, 19 Jan 2022 11:12:10 +0000
Message-ID: <155605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155605
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
in #154564 secret management was redone for bookstack. Now I can't place a mail password as secret. It's also appended with `Mail`:
```console
❯ cat .env
APP_CONFIG_CACHE=/run/bookstack/cache/config.php
APP_EVENTS_CACHE=/run/bookstack/cache/events.php
APP_KEY=<<APPKEY>>
APP_PACKAGES_CACHE=/run/bookstack/cache/packages.php
APP_ROUTES_CACHE=/run/bookstack/cache/routes-v7.php
APP_SERVICES_CACHE=/run/bookstack/cache/services.php
APP_URL=https://wiki.example.com
DB_DATABASE=bookstack
DB_HOST=localhost
DB_PORT=3306
DB_USERNAME=bookstack
MAIL_DRIVER=smtp
MAIL_FROM=wiki@example.com
MAIL_FROM_NAME=Wiki
MAIL_HOST=mail.example.com
MAIL_PASSWORD=<<APPKEY>>Mail
MAIL_PORT=587
MAIL_USERNAME=wiki@example.com
SESSION_SECURE_COOKIE=true
```
### Notify maintainers
@talyz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155605
