From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 17:09:22 +0000
Message-ID: <211615.rc1082843918@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.8c6eed63c17c@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.8c6eed63c17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1082843918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/cups-browsed/default.nix b/pkgs/applications/printing/cups-browsed/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libcupsfilters]
> +    ++ lib.optionals withAvahi [ avahi ]
> +    ++ lib.optionals withLDAP [ openldap ]
> +    ++ lib.optionals stdenv.isDarwin [ libresolv ];
> +
> +  # From weechat:
> +  # Fix '_res_9_init: undefined symbol' error
> +  CFLAGS = lib.optionalString (stdenv.isDarwin) "-DBIND_8_COMPAT=1 -lresolv";

```suggestion
  CFLAGS = lib.optionalString stdenv.isDarwin "-DBIND_8_COMPAT=1 -lresolv";
```
those can be ommited
