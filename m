From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Tue, 13 Dec 2022 17:40:27 +0000
Message-ID: <205859.c1349236536@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1349236536
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illustris
```nix
services.sssd = {
    enable = true;
    config = ''
[sssd]
domains = <example.com>
config_file_version = 2
services = nss, pam

[nss]

[domain/files]
id_provider = files

[domain/example.com]
default_shell = /run/current-system/sw/bin/fish
krb5_store_password_if_offline = True
cache_credentials = True
krb5_realm = <EXAMPLE.COM>
id_provider = ad
fallback_homedir = /home/%d/%u
ad_domain = <example.com>
use_fully_qualified_names = True
ldap_id_mapping = True
access_provider = simple
simple_allow_users = <user>
ignore_group_members = True
'';
};
```
