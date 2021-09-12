From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mizani: init at 0.7.3
Date: Sun, 12 Sep 2021 07:42:02 +0000
Message-ID: <137458.rc706778329@nixpkgs.nixlore.dev>
In-Reply-To: <137458.patch.0bf323812d46@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev> <137458.patch.0bf323812d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458#discussion_r706778329
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "04r53dp5jbklv8l9ncgc5wiq0gx25y73h65gmmbbfkxwgsl3w78l";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib palettable pandas ];
> +
> +  checkInputs = [ pytest-cov pytestCheckHook ];

Please patch out `pytest-cov` and remove the input. This doesn't add value for us.

Something like this should do the trick:

```bash
  postPatch = ''
    substituteInPlace pytest.ini \
      --replace " --cov=mizani --cov-report=xml" ""
  '';
```
