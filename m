From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmledit: 0.9.15 -> 0.9.17
Date: Sat, 01 Apr 2023 00:35:51 +0000
Message-ID: <203936.rc1155026487@nixpkgs.nixlore.dev>
In-Reply-To: <203936.patch.3e81474faf6e@nixpkgs.nixlore.dev>
References: <203936@nixpkgs.nixlore.dev> <203936.patch.3e81474faf6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203936#discussion_r1155026487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qxmledit/default.nix b/pkgs/applications/editors/qxmledit/default.nix
> @@ -1,14 +1,19 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-UzN5U+aC/uKokSdeUG2zv8+mkaH4ndYZ0sfzkpQ3l1M=";
> +  };
> +  nativeBuildInputs = [ qmake ];
> +  buildInputs = [ qtbase qtxmlpatterns qtsvg qtscxml qtquick1 libGLU ];
> +  qmakeFlags = [ "CONFIG+=release" ];
> +  outputs = [ "out" "doc" ];

```suggestion
  pname = "qxmledit";
  version = "0.9.17";

  outputs = [ "out" "doc" ];

  src = fetchFromGitHub {
    owner = "lbellonda";
    repo = pname;
    rev = version;
    hash = "sha256-UzN5U+aC/uKokSdeUG2zv8+mkaH4ndYZ0sfzkpQ3l1M=";
  };

  nativeBuildInputs = [ qmake ];

  buildInputs = [ qtbase qtxmlpatterns qtsvg qtscxml qtquick1 libGLU ];

  qmakeFlags = [ "CONFIG+=release" ];
```
