From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Sun, 29 Nov 2020 03:22:00 +0000
Message-ID: <93897.rc532148564@nixpkgs.nixlore.dev>
In-Reply-To: <93897.patch.9943455f940b@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev> <93897.patch.9943455f940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#discussion_r532148564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    dbus-python
> +    h5py
> +    # optional TODO: add iminuit/PyMinuit and pyemf
> +  ];
> +
> +  installCheckPhase = ''
> +    substituteInPlace tests/runselftest.py \
> +      --replace "/usr/bin/env python3" "${py.python}/bin/python"

```suggestion
      --replace "/usr/bin/env python3" "${python3Packages.python}/bin/python"
```
