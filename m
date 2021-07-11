From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Sun, 11 Jul 2021 21:39:13 +0000
Message-ID: <129962.rc667538917@nixpkgs.nixlore.dev>
In-Reply-To: <129962.patch.7997c258db3f@nixpkgs.nixlore.dev>
References: <129962@nixpkgs.nixlore.dev> <129962.patch.7997c258db3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962#discussion_r667538917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/pidgin/${pname}-${version}.tar.xz";
> +    sha256 = "1n2bxg0ignn53c08cp69pj4sdg53kwlqn23rincyjmpr327fdhsy";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ]
> +    ++ lib.optionals docs [ gtk-doc docbook-xsl-nons ];

```suggestion
    ++ lib.optionals buildDocs [ gtk-doc docbook-xsl-nons ];
```
