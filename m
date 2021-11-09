From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynut2: init at 2.1.2
Date: Tue, 09 Nov 2021 19:25:17 +0000
Message-ID: <145204.rc745943413@nixpkgs.nixlore.dev>
In-Reply-To: <145204.patch.5de528e88866@nixpkgs.nixlore.dev>
References: <145204@nixpkgs.nixlore.dev> <145204.patch.5de528e88866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145204#discussion_r745943413
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # tests are broken, they import 'nut2', not 'pynut2.nut2'
> +  #checkInputs = [

Something like this could help to get the tests running:

```bash
  postPatch = ''
    substituteInPlace tests/test_nutclient.py \
      --replace "from nut2 import PyNUTClient" "from pynut2.nut2 import PyNUTClient"
  '';
```
