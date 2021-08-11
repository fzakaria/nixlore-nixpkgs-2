From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Wed, 11 Aug 2021 13:37:02 +0000
Message-ID: <129578.rc686838785@nixpkgs.nixlore.dev>
In-Reply-To: <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r686838785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "fossasia";
> +    repo = "pslab-python";
> +    rev = "v" + version;
> +    sha256 = "12n2zdbgbhrnkgf1z7hlpvgl8zycvw3qxc6fhh1srkj6j2jwvr2n";
> +  };
> +
> +  propagatedBuildInputs = [ numpy pyserial scipy ];
> +  checkInputs = [ pytest pytest-mock coverage ];

```suggestion
  checkInputs = [ pytestCheckHook pytest-mock ];
```
We don't want to generate coverage.
