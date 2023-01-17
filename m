From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 12:49:55 +0000
Message-ID: <211231.rc1072168185@nixpkgs.nixlore.dev>
In-Reply-To: <211231.r1251491340@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.r1251491340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072168185
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry-plugin-up/default.nix b/pkgs/tools/package-management/poetry-plugin-up/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-16p0emvgWa56Km8U5HualCSStbulqyINbC3Jez9Y1n0=";
> +  };
> +
> +  format = "pyproject";
> +  nativeBuildInputs = with python.pkgs; [ poetry-core pythonRelaxDepsHook ];
> +  # break dep cycle
> +  pythonRemoveDeps = [ "poetry" ];

```suggestion
  pythonRemoveDeps = 
    # break dependency cycle
    "poetry"
  ];
```
