From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Thu, 08 Oct 2020 06:37:43 +0000
Message-ID: <100007.rc501479978@nixpkgs.nixlore.dev>
In-Reply-To: <100007.patch.4b5a8a50a446@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev> <100007.patch.4b5a8a50a446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#discussion_r501479978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
> @@ -44,31 +56,16 @@ buildPythonPackage rec {
> [...]
> -  ];
> -
> -  # websockets seems to be pinned b/c in v8+ it drops py3.5 support. Not an issue here (usually py3.7+, and disabled for older py3.6)
> -  postPatch = ''
> -    substituteInPlace requirements.txt --replace "websockets>=7,<8" "websockets"
> -    substituteInPlace setup.py --replace "websockets>=7,<8" "websockets"
> -  '';
> +  ] ++ lib.optional withVisualization visualizationPackages;

otherwise you will have an shape `[[derivation]]`
```suggestion
  ] ++ lib.optionals withVisualization visualizationPackages;
```
