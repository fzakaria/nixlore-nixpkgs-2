From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: 2.1.27 -> 2.1.28
Date: Thu, 24 Feb 2022 14:51:06 +0000
Message-ID: <161417.c1049937606@nixpkgs.nixlore.dev>
In-Reply-To: <161417@nixpkgs.nixlore.dev>
References: <161417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161417#issuecomment-1049937606
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of cyrus-sasl-ac-try-run-fix.patch breaks cross-compilation.

```
[illustris@desktop:~/src]$ nix build github:mweinelt/nixpkgs/cyrus-sasl#pkgsCross.x86_64-netbsd.cyrus_sasl
error: builder for '/nix/store/lgiic0m9g1s7nsny1mca3rmcr2k39g97-cyrus-sasl-x86_64-unknown-netbsd-2.1.28.drv' failed with exit code 1;
       last 10 log lines:
       > checking for gssapi/gssapi_krb5.h... yes
       > checking whether gsskrb5_register_acceptor_identity is declared... yes
       > checking for gss_decapsulate_token... yes
       > checking for gss_encapsulate_token... yes
       > checking for gss_oid_equal... yes
       > checking for gss_get_name_attribute... yes
       > checking for gss_inquire_sec_context_by_oid... yes
       > checking for SPNEGO support in GSSAPI libraries... configure: error: in `/build/cyrus-sasl-2.1.28':
       > configure: error: cannot run test program while cross compiling
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/lgiic0m9g1s7nsny1mca3rmcr2k39g97-cyrus-sasl-x86_64-unknown-netbsd-2.1.28.drv'.
```

Can you add [this](https://github.com/illustris/nixpkgs/blob/aa0a705e010197707c4c6458298dc8aa218ff8d1/pkgs/development/libraries/cyrus-sasl/cyrus-sasl-ac-try-run-fix.patch) updated patch?
