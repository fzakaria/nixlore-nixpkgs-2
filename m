From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbound config emitted with wrong order of keys
Date: Fri, 28 May 2021 17:33:04 +0000
Message-ID: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the unbound config is sensitive to key ordering, but nix is not. this breaks when the nix order differes from the order unbound expects, eg for `define-tag`/`access-control-tag`. this may affect other combinations as well.

**To Reproduce**
configure unbound with access control using tags, eg
```
settings = {
  define-tag = ''"local"'';
  access-control-tag = [ ''::1 "local"'' ];
};
```

**Screenshots**
```
May 28 19:27:28 eisn unbound[136995]: [1622222848] unbound[136995:0] error: parse taglist, but no tags defined
May 28 19:27:28 eisn unbound[136995]: /etc/unbound/unbound.conf:14: error: could not parse tags, (define-tag them first)
May 28 19:27:28 eisn unbound[136995]: read /etc/unbound/unbound.conf failed: 1 errors in configuration file
```

**Notify maintainers**
@rissson @andir 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre291486.900115a4f7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05pre281933.7c6aa8400be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124780
