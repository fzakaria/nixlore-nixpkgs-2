From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME Combination of rate limit and "account not registered"
Date: Thu, 10 Dec 2020 15:27:24 +0000
Message-ID: <106565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106565
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I get many errors like this while redeploying a  nixops config after upgrading to 20.09:
```
Account syd@cs-syd.eu is not registered. Use 'run' to register a new account.
```
and
```
acme: Registering account for syd@cs-syd.eu
Could not complete registration
acme: error: 429 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-acct :: urn:ietf:params:acme:error:rateLimited :: Error creating new account :: too many registrations for this IP: see https://letsencrypt.org/docs/rate-limits/, url:

```
**To Reproduce**

Create many nginx hosts with `enableACME`.

**Expected behavior**

No rate limiting problems, I have <50 domains and only one account should be created based on `security.acme.email`.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixpkgs-20.09.2016.19db3e5ea27"`
 - channels(syd): `""`
 - nixpkgs: `/nix/store/g821mqxbpl2gv0l11xxzp3s1wnpqvrfk-c92939889627636e62f7c8c01d29b2a2e462f56f.tar.gz`
```
Maintainer information:
```yaml
module: nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106565
