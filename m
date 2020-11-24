From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumpver: init at 2020.1107 + python.pkgs.lexid
Date: Tue, 24 Nov 2020 15:35:27 +0000
Message-ID: <104761.rc529645240@nixpkgs.nixlore.dev>
In-Reply-To: <104761@nixpkgs.nixlore.dev>
References: <104761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104761#discussion_r529645240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pycalver/default.nix b/pkgs/applications/version-management/pycalver/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "6a194b9b14c8c81a7dbefb0659de4a156c49bf513f3bdb1aba49b371fff778d9";
> +  };
> +
> +  checkInputs = [ python3.pkgs.pytestCheckHook git mercurial];
> +  pytestFlagsArray = [ "--ignore=test/test_config.py" "--ignore=test/test_rewrite.py"];
> +
> +  propagatedBuildInputs = with python3.pkgs; [ pathlib2 click toml six setuptools ];

Can you put this before checkInputs? Build process happens logically there.
