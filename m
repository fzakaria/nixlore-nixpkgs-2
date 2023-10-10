From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Tue, 10 Oct 2023 08:37:59 +0000
Message-ID: <259224.rc1351867511@nixpkgs.nixlore.dev>
In-Reply-To: <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev> <259224.patch.d559e9cdb130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#discussion_r1351867511
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-HutziAzhIDYP8upNPieL2GNrxPBHUCVs09FFxdSqeBs=";
> +  };
> +
> +  nativeBuildInputs = [ copyDesktopItems ];
> +
> +  propagatedBuildInputs = [ onedrive ] ++
> +  builtins.attrValues { inherit (python3Packages) pyside6 requests; };

I suggest the more canonical way to write this:

```nix
  propagatedBuildInputs = [ onedrive ] ++ (with python3Packages; [ pyside6 requests ]);
```
