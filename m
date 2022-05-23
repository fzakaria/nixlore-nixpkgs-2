From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME renewal retries too many times on failure, leads to hitting rate limit
Date: Mon, 23 May 2022 19:36:18 +0000
Message-ID: <174172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174172
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Due to a misconfiguration, Nginx wasn't starting up and so ACME renewal was failing.

This leads to rate limits which prevent a certificate being issued once the configuration is fixed.
```
acme: error: 429 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:rateLimited :: Error creating new order :: too many failed authorizations recently: see https://letsencrypt.org/docs/rate-limits/
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Misconfigure Nginx whilst at the same time adding a new virtualhost with `enableACME = true;`. What I did was add a `map` directive inside a location's `extraConfig`.
2. Switch in to that configuration
3. Wait.
4. `journalctl -eu acme-mydomain`.

I can see the process restarting every few seconds, usually about 10 seconds but sometimes less.

### Expected behavior
A clear and concise description of what you expected to happen.

The retry interval should be larger if the authorisation did not succeed (or even in general). Perhaps we could stop retrying on a 429 as well.

### Notify maintainers

I'm not sure which people to notify for `maintainers = lib.teams.acme.members;`, sorry.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.107, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/3g25cg20m43hvsy17d7nz0jxwk79a77w-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174172
