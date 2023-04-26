From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-ansible: 2.2.4 -> 3.0.0
Date: Wed, 26 Apr 2023 23:43:24 +0000
Message-ID: <228427.rc1178493546@nixpkgs.nixlore.dev>
In-Reply-To: <228427.patch.04635513649f@nixpkgs.nixlore.dev>
References: <228427@nixpkgs.nixlore.dev> <228427.patch.04635513649f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228427#discussion_r1178493546
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
> @@ -1,46 +1,46 @@
> [...]
> -    sha256 = "0vr015msciwzz20zplxalfmfx5hbg8rkf8vwjdg3z12fba8z8ks4";
> +    sha256 = "sha256-kxOp7ScpIIzEbM4VQa+3ByHzkPS8pzdYq82rggF9Fpk=";
>    };
>  
> -  patchPhase = ''
> -    sed -i "s/'setuptools-markdown'//g" setup.py
> +  postPatch = ''
> +    substituteInPlace tests/conftest.py inventory --replace '/usr/bin/env' '${coreutils}/bin/env'

Weird I thought `/usr/bin/env` was nix friendly but it is absent in the sandbox.
