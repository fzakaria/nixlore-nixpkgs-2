From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Tue, 13 Jul 2021 22:05:34 +0000
Message-ID: <125350.rc669141538@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r669141538
X-GitHub-Login: SuperSandro2000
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

```suggestion
  systems = rec {
    x86_64-linux = {
      src = fetchurl {
        url = "https://github.com/vaticle/typedb/releases/download/${version}/typedb-all-linux-${version}.tar.gz";
        sha256 = "00wvkiahmrys32ckp6r59bbrzfd7jzsphniyjdj4p9bh7k339gn2";
      };
      dir = "typedb-all-linux-${typedbVersion}";
    };
    x86_64-darwin = {
      src = fetchzip {
        url = "https://github.com/vaticle/typedb/releases/download/${version}/typedb-all-mac-${version}.zip";
        sha256 = "1njvssv9h0m13jz0ims96nfl1fjyk7lv8jdb6apcqpbkw7ykz8h8";
      };
      dir = "typedb-all-mac-${typedbVersion}";
    };
    x86_64-windows = {
      src = fetchzip {
        url = "https://github.com/vaticle/typedb/releases/download/${version}/typedb-all-windows-${version}.zip";
```
