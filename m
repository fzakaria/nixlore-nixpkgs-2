From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.keyutils: fix cross
Date: Fri, 12 Nov 2021 22:52:50 +0000
Message-ID: <145652.rc748628938@nixpkgs.nixlore.dev>
In-Reply-To: <145652.rc748503352@nixpkgs.nixlore.dev>
References: <145652@nixpkgs.nixlore.dev> <145652.rc748503352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145652#discussion_r748628938
X-GitHub-Login: Artturin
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

https://stackoverflow.com/a/66055075
`For future readers, this can also happen if you name a python file the same name as a dependency your project uses.`
