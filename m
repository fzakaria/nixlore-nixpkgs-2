From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: init at 1.0.1
Date: Wed, 08 Mar 2023 23:27:47 +0000
Message-ID: <219987.rc1130195877@nixpkgs.nixlore.dev>
In-Reply-To: <219987.patch.9ee646eec758@nixpkgs.nixlore.dev>
References: <219987@nixpkgs.nixlore.dev> <219987.patch.9ee646eec758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219987#discussion_r1130195877
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dooit/default.nix b/pkgs/tools/misc/dooit/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace 'textual = "^0.12.1"' 'textual = "*"' \
> +      --replace 'tzlocal = "2.1"' 'tzlocal = ">2.1"'
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];

```suggestion
  # Required versions not available
  pythonRelaxDeps = [
    "textual"
    "tzlocal"
  ];
  
  nativeBuildInputs = with python3.pkgs; [
    poetry-core
    pythonRelaxDepsHook
  ];
```
