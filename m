From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Mon, 10 Apr 2023 11:21:54 +0000
Message-ID: <205859.c1501709200@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1501709200
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason the `bundled-libraries` flag isn't being passed when `enableLDAP` is true? I've been experiencing a very similar talloc-related segfault trying to use SSSD's winbind idmap plugin, and I was able to resolve it by forcing the relevant changes as follows:

```nix
(pkgs.samba.override { enableLDAP = true; }).overrideAttrs (old: {
  buildInputs = old.buildInputs ++ (with pkgs; [ ldb talloc tevent ]);
  wafConfigureFlags = old.wafConfigureFlags ++ [
    "--bundled-libraries=!ldb,!pyldb-util!talloc,!pytalloc-util,!tevent,!tdb,!pytdb"
  ];
}
```

This change doesn't appear to have any adverse effects on Samba's LDAP/AD capabilities.
