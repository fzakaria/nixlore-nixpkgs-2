From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 15 Jan 2023 18:27:36 +0000
Message-ID: <207115.rc1070661236@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.6d299334b0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1070661236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,256 @@
> [...]
> +                1. Authenticate as an IPA user authorized to join new hosts, e.g. kinit admin@${cfg.realm}
> +                2. Join the domain and obtain the keytab file: ipa-join
> +                3. Install the keytab file: sudo install -m 600 krb5.keytab /etc/
> +                4. Restart sssd systemd service: sudo systemctl restart sssd
> +
> +      EOF
> +            fi
> +    '';

```suggestion
    system.activationScripts.ipa = stringAfter [ "etc" ] ''
      # libcurl requires a hard copy of the certificate
      if ! ${pkgs.diffutils}/bin/diff ${cfg.certificate} /etc/ipa/ca.crt > /dev/null 2>&1; then
        rm -f /etc/ipa/ca.crt
        cp ${cfg.certificate} /etc/ipa/ca.crt
      fi

      if [ ! -f /etc/krb5.keytab ]; then
        cat <<EOF

          In order to complete FreeIPA integration, please join the domain by completing the following steps:
          1. Authenticate as an IPA user authorized to join new hosts, e.g. kinit admin@${cfg.realm}
          2. Join the domain and obtain the keytab file: ipa-join
          3. Install the keytab file: sudo install -m 600 krb5.keytab /etc/
          4. Restart sssd systemd service: sudo systemctl restart sssd

        EOF
      fi
    '';
```
