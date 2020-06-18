From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: execute a single lego command
Date: Thu, 18 Jun 2020 19:56:54 +0000
Message-ID: <91042.rc442468949@nixpkgs.nixlore.dev>
In-Reply-To: <91042.patch.cc37d7edd785@nixpkgs.nixlore.dev>
References: <91042@nixpkgs.nixlore.dev> <91042.patch.cc37d7edd785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91042#discussion_r442468949
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -332,11 +338,18 @@ in
>                      ExecStart = pkgs.writeScript "acme-start" ''
>                        #!${pkgs.runtimeShell} -e
>                        test -L ${spath}/accounts -o -d ${spath}/accounts || ln -s ../accounts ${spath}/accounts
> -                      ${pkgs.lego}/bin/lego ${renewOpts} || ${pkgs.lego}/bin/lego ${runOpts}
> +                      LEGO_ARGS=(${runOpts})
> +                      if [ -e ${spath}/certificates/${keyName}.crt ]; then
> +                        REQUESTED_DOMAINS="${requestedDomains}"
> +                        EXISTING_DOMAINS="$(openssl x509 -text -in ${spath}/certificates/${keyName}.crt -noout | perl -l -0777 -ne '@names=/\bDNS:([^\s,]+)/g; print join(";", sort @names);')"

Maybe we can get rid of the perl dependency and instead rely on `coreutils` and `gnused`. I dabbled a bit and got to this:

```
openssl x509 -in cert.pem -noout -ext subjectAltName | tail -n1 | tr -d ' ' | sed -e 's/DNS://g' -e 's/,/;/g'
```

The SAN in the certificates are already sorted, probably because they were requested in that order.
