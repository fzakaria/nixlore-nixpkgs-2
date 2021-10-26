From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-exit: init at 1.2.0
Date: Tue, 26 Oct 2021 11:14:09 +0000
Message-ID: <136277.rc736418621@nixpkgs.nixlore.dev>
In-Reply-To: <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
References: <136277@nixpkgs.nixlore.dev> <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136277#discussion_r736418621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pylint-exit/default.nix b/pkgs/development/tools/pylint-exit/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0hwfny48g394visa3xd15425fsw596r3lhkfhswpjrdk2mnk3cny";
> +  };
> +
> +  # Converting the shebang manually as it is not picked up by patchShebangs
> +  postPatch = ''
> +    substituteInPlace pylint_exit.py \
> +      --replace "#!/usr/local/bin/python" "#!${python}/bin/python"

```suggestion
      --replace "#!/usr/local/bin/python" "#!${python.interpreter}"
```
