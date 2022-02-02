From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd + AD/LDAP stopped working after update to 21.11 or unstable due to misconfigured SASL
Date: Wed, 02 Feb 2022 18:44:15 +0000
Message-ID: <157803.c1028244903@nixpkgs.nixlore.dev>
In-Reply-To: <157803@nixpkgs.nixlore.dev>
References: <157803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157803#issuecomment-1028244903
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.sssd = {
    enable = true;
    config = ''
[sssd]
domains = ${domain}
config_file_version = 2
services = nss, pam

[nss]

[domain/files]
id_provider = files

[domain/${domain}]
default_shell = /run/current-system/sw/bin/fish
krb5_store_password_if_offline = True
cache_credentials = True
krb5_realm = ${DOMAIN}
id_provider = ad
fallback_home = /home/%d/%u
ad_domain = ${domain}
use_fully_qualified_names = True
ldap_id_mapping = True
access_provider = simple
simple_allow_users = ${domain_users}
ignore_group_members = True
'';
};
```
