From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Tue, 15 Sep 2020 13:05:53 +0000
Message-ID: <97996.rc488650419@nixpkgs.nixlore.dev>
In-Reply-To: <97996.patch.4b600f9e6e58@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev> <97996.patch.4b600f9e6e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#discussion_r488650419
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcrypt/3_1.nix b/pkgs/development/python-modules/bcrypt/3_1.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "3.1.7";
> +  pname = "bcrypt";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0b0069c752ec14172c5f78208f1863d7ad6755a6fae6fe76ec2c80d13be41e42";
> +  };
> +  buildInputs = [ pycparser mock pytest py ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
I don't see any reference to ``pycparser, mock, py`` in the ``requirements.txt`` or ``setup.py``, so these are probably unnecessary.
