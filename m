From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-ansible: 2.2.4 -> 3.0.0
Date: Wed, 26 Apr 2023 23:44:09 +0000
Message-ID: <228427.rc1178493892@nixpkgs.nixlore.dev>
In-Reply-To: <228427.patch.04635513649f@nixpkgs.nixlore.dev>
References: <228427@nixpkgs.nixlore.dev> <228427.patch.04635513649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228427#discussion_r1178493892
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
> @@ -1,46 +1,46 @@
> [...]
> -  patchPhase = ''
> -    sed -i "s/'setuptools-markdown'//g" setup.py
> +  postPatch = ''
> +    substituteInPlace tests/conftest.py inventory --replace '/usr/bin/env' '${coreutils}/bin/env'
>    '';
>  
> -  buildInputs = [ pytest ];
> +  nativeCheckInputs =  [ pytestCheckHook coverage ];

I asked upstream if coverage is really required.
