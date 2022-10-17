From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.tox: fix toml dependency
Date: Mon, 17 Oct 2022 08:23:51 +0000
Message-ID: <196360.rc996755337@nixpkgs.nixlore.dev>
In-Reply-To: <196360.patch.b2e0ab30c182@nixpkgs.nixlore.dev>
References: <196360@nixpkgs.nixlore.dev> <196360.patch.b2e0ab30c182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196360#discussion_r996755337
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
> @@ -8,15 +8,20 @@
> [...]
>    pname = "tox";
>    version = "3.26.0";
>  
>    buildInputs = [ setuptools-scm ];
> -  propagatedBuildInputs = [ packaging pluggy py six virtualenv toml filelock ];
> +  propagatedBuildInputs = [ packaging pluggy py six virtualenv filelock ]
> +                          ++ lib.optional (pythonAtLeast "3.7" && pythonOlder "3.11") tomli
> +                          ++ lib.optional (pythonOlder "3.7") toml;

We don't have any Python older than 3.7 so this and toml can be removed. Or is this meant for Python2?
