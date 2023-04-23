From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] functiontrace: add functiontrace-server dependency
Date: Sun, 23 Apr 2023 22:06:31 +0000
Message-ID: <224570.rc1174659680@nixpkgs.nixlore.dev>
In-Reply-To: <224570.rc1167378495@nixpkgs.nixlore.dev>
References: <224570@nixpkgs.nixlore.dev> <224570.rc1167378495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224570#discussion_r1174659680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
> @@ -15,17 +10,21 @@ buildPythonPackage rec {
> [...]
> -    toml
> -  ];
> +  nativeBuildInputs = [ setuptools toml ];
>  
>    pythonImportsCheck = [ "functiontrace" ];
>  
> +  # `functiontrace` needs `functiontrace-server` in its PATH.
> +  propagatedBuildInputs = [ functiontrace-server ];

Yes, like ocfox said.
