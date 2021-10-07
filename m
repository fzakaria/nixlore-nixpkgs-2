From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Patch gtk-mac-integration to disable building Carbon components
Date: Thu, 07 Oct 2021 06:09:28 +0000
Message-ID: <140819.rc723873046@nixpkgs.nixlore.dev>
In-Reply-To: <140819.patch.64f65330b01b@nixpkgs.nixlore.dev>
References: <140819@nixpkgs.nixlore.dev> <140819.patch.64f65330b01b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140819#discussion_r723873046
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk-mac-integration/default.nix b/pkgs/development/libraries/gtk-mac-integration/default.nix
> @@ -2,16 +2,18 @@
> [...]
>      owner = "GNOME";
>      repo = pname;
>      rev = "${pname}-${version}";
> -    sha256 = "1w0agv4r0daklv5d2f3l0c10krravjq8bj9hsdsrpka48dbnqmap";
> +    sha256 = "0sc0m3p8r5xfh5i4d7dg72kfixx9yi4f800y43bszyr88y52jkga";
>    };
>  
> +  patches = [ ./disable-carbon-components.patch ];

```suggestion
  patches =
    # Workaround for https://gitlab.gnome.org/GNOME/gtk-mac-integration/-/issues/7
    lib.optional (stdenv.isDarwin && stdenv.isAarch64) ./disable-carbon-components.patch;
```
