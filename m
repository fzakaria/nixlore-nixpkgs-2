From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gitlab.enable causes `PostgreSQL >=12 is required to run GitLab 14.`
Date: Sun, 27 Jun 2021 11:44:51 +0000
Message-ID: <128304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128304
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Bug description**
Using the configuration provided by the manual (https://nixos.org/manual/nixos/stable/index.html#module-services-gitlab), `nixos-rebuild switch --upgrade` fails an assertion:

```
error: 
Failed assertions:
- PostgreSQL >=12 is required to run GitLab 14.
(use '--show-trace' to show detailed location information)
```

I believe this is the case since this commit:
https://github.com/NixOS/nixpkgs/commit/2297eb35e5b92f657b85dfe4ee535e2323e360c1#diff-1bad593adeddc511525070bb59181faed3399d0b8196ceef26a179f8205814b2

Is it because the branch on line 13 is never taken so `config.services.postgresql.package` is used instead of `pkgs.postgresql_12` because `config.services.prostgresql.enable` is set to true on line 862?. I don't have other services enabled that rely on postgresql.

I'm new to Nix so this hypothesis may be incorrect.

**Expected behavior**
Setting `gitlab.enable` to true should pull in `pkgs.postgresql_12` instead of using the default 11.

**Notify maintainers**
@yu-re-ka 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.gitlab
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128304
