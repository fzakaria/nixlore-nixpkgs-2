From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Sun, 17 Jan 2021 10:00:55 +0000
Message-ID: <107845.rc559125841@nixpkgs.nixlore.dev>
In-Reply-To: <107845.r570041192@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.r570041192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r559125841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel2/default.nix b/pkgs/development/libraries/openbabel2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      url = "https://github.com/openbabel/openbabel/commit/ee11c98a655296550710db1207b294f00e168216.patch";
> +      sha256 = "0wjqjrkr4pfirzzicdvlyr591vppydk572ix28jd2sagnfnf566g";
> +    })
> +  ];
> +
> +  buildInputs = [ zlib libxml2 eigen python cairo pcre ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```

We are currently doing treewide changes after which pkgconfig is no longer allowed.
