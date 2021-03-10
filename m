From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Wed, 10 Mar 2021 10:31:21 +0000
Message-ID: <115729.rc591331206@nixpkgs.nixlore.dev>
In-Reply-To: <115729.patch.cd299365778d@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev> <115729.patch.cd299365778d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#discussion_r591331206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmigemo/default.nix b/pkgs/development/python-modules/cmigemo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  preConfigure = ''
> +    export LDFLAGS="-L${pkgs.cmigemo}/lib"
> +    export CPPFLAGS="-I${pkgs.cmigemo}/include"
> +    export LD_LIBRARY_PATH="${pkgs.cmigemo}/lib"
> +  '';
> +
> +  postPatch = ''
> +    sed -i 's~dict_path_base = "/usr/share/cmigemo"~dict_path_base = "/${pkgs.cmigemo}/share/migemo"~g' test/test_cmigemo.py

```suggestion
    sed -i 's~dict_path_base = "/usr/share/cmigemo"~dict_path_base = "/${cmigemo}/share/migemo"~g' test/test_cmigemo.py
```

Also can we use substituteInPlace here? The advantage is that it does not fail silently.
