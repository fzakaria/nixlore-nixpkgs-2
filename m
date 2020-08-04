From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: AuthorizedKeysCommand permissions problem
Date: Tue, 04 Aug 2020 11:35:14 +0000
Message-ID: <94653.c668543553@nixpkgs.nixlore.dev>
In-Reply-To: <94653@nixpkgs.nixlore.dev>
References: <94653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94653#issuecomment-668543553
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `nixos/modules/services/misc/sssd.nix` for an example. This is configuration I include in my `nixops` network for every machine:
```
    environment.etc."ssh/auth" = {
      mode = "0555";
      text = ''
        #!${pkgs.stdenv.shell}
        . /etc/ssh/auth.env
        ${pkgs.openldap}/bin/ldapsearch \
          -H "$LDAP_URI" \
          -w "$LDAP_PASSWORD" \
          -D "$LDAP_BIND_DN" \
          -b "$LDAP_BASE_DN" \
          -o ldif-wrap=no \
          "(sAMAccountName=$1)" sshPublicKeys | ${pkgs.gnused}/bin/sed -n 's/^[ \t]*sshPublicKeys:[ \t]*\(.*\)/\1/p'
      '';
    };

    deployment.keys."auth.env" = {
      user = "nobody";
      group = "nogroup";
      permissions = "0400";
      destDir = "/etc/ssh";
      keyFile = ../keys/auth.env;
    };
```
