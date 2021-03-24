From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.forbiddenfruit: unbreak
Date: Wed, 24 Mar 2021 09:04:12 +0000
Message-ID: <117400.rc600289121@nixpkgs.nixlore.dev>
In-Reply-To: <117400.rc600267224@nixpkgs.nixlore.dev>
References: <117400@nixpkgs.nixlore.dev> <117400.rc600267224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117400#discussion_r600289121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/forbiddenfruit/default.nix b/pkgs/development/python-modules/forbiddenfruit/default.nix
> @@ -1,28 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "16chhrxbbmg6lfbzm532fq0v00z8qihcsj0kg2b5jlgnb6qijwn8";
>    };
>  
>    checkInputs = [ nose ];
>  
> +  preBuild = ''
> +    export FFRUIT_EXTENSION="true";

No because mkDerivation translations everything it does not understand into bash ENVs or functions which is probably being removed in the far future.

It does no type checking or anything on them and it is also not clear which build step requires this ENV.
