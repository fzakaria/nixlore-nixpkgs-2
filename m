From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAM integration does not allow per-application configuration
Date: Wed, 20 Sep 2023 18:19:37 +0000
Message-ID: <256342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256342
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

PAM can be configured per-application by writing specific configs in files usually at `/etc/pam.d/<app>`. NixOS's pam integration concatenates all PAM settings together into one file and soft links that file as `/etc/pam.d/...` such as `sudo` and `login`.

The impact is less configurable system.  For example, you can't have `pam_u2f` as `sufficent` for sudo while having it as `required` for login.

### Notify maintainers

Maintainer unknown but maybe @tensor5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256342
