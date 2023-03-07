From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bind (named) should be reloaded instead of restarted
Date: Tue, 07 Mar 2023 20:25:31 +0000
Message-ID: <220038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220038
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since bind keeps the cache in memory, restarting whenever config changes can cause issues with rate limiting by upstream servers.
Bind has the wheels in place to be reloaded on config change but the way the service is implemented in nixOS forces restarts even for noop changes.

### Steps to reproduce

- nixos-rebuild ...

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.20230218.e6d5772`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220038
