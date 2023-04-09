From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sca2d: init at 0.2.0
Date: Sun, 09 Apr 2023 00:34:07 +0000
Message-ID: <223097.rc1161174306@nixpkgs.nixlore.dev>
In-Reply-To: <223097.patch.047cb6195d5c@nixpkgs.nixlore.dev>
References: <223097@nixpkgs.nixlore.dev> <223097.patch.047cb6195d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223097#discussion_r1161174306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sca2d/default.nix b/pkgs/development/tools/sca2d/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +          disabledTestPaths = [ "tests/test_nearley/test_nearley.py" ];
> +        });
> +      };
> +    in
> +    python3.override {
> +      inherit packageOverrides;
> +      self = python;
> +    };

```suggestion
  python = python3.override {
    packageOverrides = self: super: {
      lark010 = super.lark.overridePythonAttrs (old: rec {
        version = "0.10.0";

        src = fetchFromGitHub {
          owner = "lark-parser";
          repo = "lark";
          rev = "refs/tags/${version}";
          sha256 = "sha256-ctdPPKPSD4weidyhyj7RCV89baIhmuxucF3/Ojx1Efo=";
        };

        disabledTestPaths = [ "tests/test_nearley/test_nearley.py" ];
      });
    };
    self = python;
  };
```
