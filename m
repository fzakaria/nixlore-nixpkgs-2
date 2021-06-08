From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenLDAP not working after upgrade to 21.05
Date: Tue, 08 Jun 2021 20:04:49 +0000
Message-ID: <126261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126261
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After I converted my configuration back to the OLC format (which is a very annoying task especially when I already converted from OLC to the config file format when I switched to NixOS), OpenLDAP isn't starting anymore.

**To Reproduce**
1. `systemctl start openldap.service`
2. `journalctl -u openldap.service`

```
Jun 08 19:43:22 lech systemd[1]: Starting LDAP server...
Jun 08 19:43:22 lech openldap-pre-start[3136]: 60bfc85a str2entry: entry -1 has no dn
Jun 08 19:43:22 lech openldap-pre-start[3136]: slapadd: could not parse entry (line=886)
Jun 08 19:43:22 lech slapadd[3136]: DIGEST-MD5 common mech free
Jun 08 19:43:22 lech systemd[1]: openldap.service: Control process exited, code=exited, status=1/FAILURE
Jun 08 19:43:22 lech systemd[1]: openldap.service: Failed with result 'exit-code'.
Jun 08 19:43:22 lech systemd[1]: Failed to start LDAP server.
```

**Expected behavior**
OpenLDAP should start without any problems.

**Additional context**
The script `openldap-pre-start` is trying to load the database with a generated configuration, that includes the schemas to be included. This is configured with services.openldap.settings.attrs.children."cn-schema".includes. This configuration results in the following section of the generated ldif file:

```
dn: cn=schema,cn=config
cn: schema
objectClass: olcSchemaConfig

include: file:///nix/store/1355lwpqmh9mbm11sdkn0d8hk2rbs38b-openldap-2.4.58/etc/schema/core.ldif

include: file:///nix/store/1355lwpqmh9mbm11sdkn0d8hk2rbs38b-openldap-2.4.58/etc/schema/cosine.ldif

include: file:///nix/store/1355lwpqmh9mbm11sdkn0d8hk2rbs38b-openldap-2.4.58/etc/schema/inetorgperson.ldif

include: file:///etc/evolutionperson.schema

```

I don't think that this can work because of the empty lines within the cn=schema,cn=config section which makes it actually multiple sections.

I think the problem is in the following Nix script:

```
  attrsToLdif = dn: { attrs, children, includes, ... }: [''
            dn: ${dn}
            ${lib.concatStringsSep "\n" (lib.flatten (lib.mapAttrsToList valueToLdif attrs))}
          ''] ++ (map (path: "include: file://${path}\n") includes) ++ (
            lib.flatten (lib.mapAttrsToList (name: value: attrsToLdif "${name},${dn}" value) children)
          );
```

A newline gets added within the `map (path: "include: file://${path}\n") includes` as well as in the line above.

**Notify maintainers**
@lovek323 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126261
