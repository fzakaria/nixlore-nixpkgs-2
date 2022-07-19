From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap clients ignore system-wide LDAP client configuraiton in /etc/ldap.conf
Date: Tue, 19 Jul 2022 09:13:35 +0000
Message-ID: <181937.c1188803591@nixpkgs.nixlore.dev>
In-Reply-To: <181937@nixpkgs.nixlore.dev>
References: <181937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181937#issuecomment-1188803591
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised that changing `schemadir` is probably unwise. Not only does it break some other packages (like python-ldap) and some Nixos tests, it will also break any users who have configured slapd to refer to the schemas under `etc/schema`, as I myself have:

```
      children = {
        "cn=schema".includes = [
          "${pkgs.openldap}/etc/schema/core.ldif"
          "${pkgs.openldap}/etc/schema/cosine.ldif"
          "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
          "${pkgs.openldap}/etc/schema/nis.ldif"
          ./files/openssh-lpk.ldif
          #./files/pgpkeyowner.ldif
        ];
        ...
```

And changing `schemadir` is not necessary to fix the bug anyway. It seems that the approach of passing `sysconfdir` differently in compile and install works. I'll send a PR for it.
