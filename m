From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mizani: init at 0.7.3
Date: Sat, 13 Nov 2021 00:23:23 +0000
Message-ID: <137458.rc748652389@nixpkgs.nixlore.dev>
In-Reply-To: <137458.rc748419919@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev> <137458.rc748419919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458#discussion_r748652389
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pytest.ini --replace " --cov=mizani --cov-report=xml" ""
> +  '';
> +
> +  propagatedBuildInputs = [ matplotlib palettable pandas ];
> +
> +  checkInputs = [ pytestCheckHook ];

Good catch! Done in https://github.com/NixOS/nixpkgs/pull/137458/commits/0bf323812d46ff811fcb3e7f74fdddf5d64c8497
