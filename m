From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.4 -> 2.2.14
Date: Sun, 27 Jun 2021 15:49:14 +0000
Message-ID: <128273.rc659340870@nixpkgs.nixlore.dev>
In-Reply-To: <128273.patch.130932bacbb7@nixpkgs.nixlore.dev>
References: <128273@nixpkgs.nixlore.dev> <128273.patch.130932bacbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128273#discussion_r659340870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -18,29 +18,23 @@ let
> [...]
>      repo = "aws-cli";
>      rev = version;
> -    sha256 = "sha256-MctW31X012DXY16qS6AP6nLiaAt/cuA8iMwGm0oXi6M=";
> +    sha256 = "sha256-LU9Tqzdi8ULZ5y3FbfSXdrip4NcxFkXRCTpVGo05LcM=";
>    };
>  
>    postPatch = ''
> +    substituteInPlace setup.py --replace "awscrt==0.11.13" "awscrt~=0.11.13"

Please combine all those substituteInPlace.
