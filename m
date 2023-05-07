From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sun, 07 May 2023 18:40:15 +0000
Message-ID: <211615.rc1186896961@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.8c6eed63c17c@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.8c6eed63c17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1186896961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/cups-browsed/default.nix b/pkgs/applications/printing/cups-browsed/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # From weechat:
> +  # Fix '_res_9_init: undefined symbol' error
> +  CFLAGS = lib.optionalString stdenv.isDarwin "-DBIND_8_COMPAT=1 -lresolv";
> +
> +  configureFlags = [ "--with-rcdir=no" ]
> +    ++ lib.optionals (!withAvahi) [ "--disable-avahi" ]
> +    ++ lib.optionals (!withLDAP) [ "--disable-ldap" ];

Same here:

```suggestion
  configureFlags = [
    "--with-rcdir=no"
  ] ++ lib.optionals (!withAvahi) [
    "--disable-avahi"
  ] ++ lib.optionals (!withLDAP) [
    "--disable-ldap"
  ];
```

or just

```suggestion
  configureFlags = [
    "--with-rcdir=no"
    (lib.enableFeature withAvahi "avahi")
    (lib.enableFeature withLDAP "ldap"
  ];
```
