From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Wed, 14 Jul 2021 07:29:28 +0000
Message-ID: <125350.rc669361588@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc669141538@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc669141538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r669361588
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +        url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-mac-2.1.1.zip";
> +        sha256 = "1njvssv9h0m13jz0ims96nfl1fjyk7lv8jdb6apcqpbkw7ykz8h8";
> +      };
> +      dir = "typedb-all-mac-${typedbVersion}";
> +    };
> +    x86_64-windows = {
> +      src = fetchzip {
> +        url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-windows-2.1.1.zip";

@SuperSandro2000 No need for `rec`. You only introduce `version` references, which don't come from this attrset.
