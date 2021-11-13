From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.keyutils: fix cross
Date: Sat, 13 Nov 2021 10:56:52 +0000
Message-ID: <145652.rc748710934@nixpkgs.nixlore.dev>
In-Reply-To: <145652.rc748503352@nixpkgs.nixlore.dev>
References: <145652@nixpkgs.nixlore.dev> <145652.rc748503352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145652#discussion_r748710934
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -12,6 +12,10 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.py --replace '"pytest-runner"' ""
> +  '';
> +
>    buildInputs = [ keyutils ];
>    checkInputs = [ pytest pytest-runner ];

So I should leave it as-is, right?
