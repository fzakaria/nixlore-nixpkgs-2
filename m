From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_viking:_1.8_=E2=86=92_1.9?=
Date: Mon, 05 Apr 2021 18:35:20 +0000
Message-ID: <118618.rc607254427@nixpkgs.nixlore.dev>
In-Reply-To: <118618.patch.93a484f72bf2@nixpkgs.nixlore.dev>
References: <118618@nixpkgs.nixlore.dev> <118618.patch.93a484f72bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118618#discussion_r607254427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/viking/default.nix b/pkgs/applications/misc/viking/default.nix
> @@ -1,60 +1,63 @@
> [...]
> -      url = "https://github.com/viking-gps/viking/commit/995feefcb97bdb1590ed018224cf47ce197fe0c1.patch";
> -      sha256 = "1xb0b76kg690fag9mw3yfj5k766jmqp1sm8q4f29n1h3nz5g8izd";
> -    })
> -  ];
> +  postPatch = ''
> +    substituteInPlace help/Makefile.in \
> +      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" \
> +                "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"

```suggestion
      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" \
        "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
```

This should just work if you add docbook_xsl to nativeBuildInputs which would be preferred.
