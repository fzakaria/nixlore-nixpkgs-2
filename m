From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Fri, 07 Jul 2023 20:32:45 +0000
Message-ID: <238630.rc1256438409@nixpkgs.nixlore.dev>
In-Reply-To: <238630.patch.532b6a241764@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev> <238630.patch.532b6a241764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#discussion_r1256438409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    rm MetaWear-SDK-Cpp/src/metawear/dfu/cpp/json.hpp
> +
> +    substituteInPlace MetaWear-SDK-Cpp/src/metawear/dfu/cpp/file_operations.cpp \
> +        --replace '#include "json.hpp"' '#include <nlohmann/json.hpp>'
> +    cat MetaWear-SDK-Cpp/src/metawear/dfu/cpp/file_operations.cpp

```suggestion
```
