From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mininet: 2.3.0d6 -> 2.3.0
Date: Thu, 10 Jun 2021 18:18:32 +0000
Message-ID: <126470.rc649419576@nixpkgs.nixlore.dev>
In-Reply-To: <126470.patch.bceed2b6944f@nixpkgs.nixlore.dev>
References: <126470@nixpkgs.nixlore.dev> <126470.patch.bceed2b6944f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126470#discussion_r649419576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
> @@ -9,22 +9,24 @@ let
> [...]
>    buildFlags = [ "mnexec" ];
>    makeFlags = [ "PREFIX=$(out)" ];
>  
>    pythonPath = [ python.pkgs.setuptools ];
> -  buildInputs = [ python which help2man ];
> +  nativeBuildInputs = [ help2man ];
> +
> +  propagatedBuildInputs = [ python which ];

Python3?
