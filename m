From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 12:54:51 +0000
Message-ID: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a bit selfish, but that's what I was looking for in the .md when I wanted to quickly add a user without adding the password in the store on a local machine. Happy to reword or try another way of describing it.

----
nixops and similar are great, but require an upfront cost that is no longer necessary now systemd can read root-only files for restricted services through `LoadCredential`

Suggest the native method first in the service readme for simplicity

-----

Note: it'd make more sense to set `$CREDENTIALS_DIRECTORY/matrix-shared-secret` instead of hardcoding `/run/credentials/<service>`, but that doesn't pass types.path check. The service name is made explicit when setting LoadCredential anyway, so this constant should be safe to use.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Cc @ma27 @fadenb @mguentner @ralith @sumnerevans @NickCao @dali99 (matrix team)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260212
base-commit: 95a8f74020b744e121e3e5e639f5337c8ae1f482
