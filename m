From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ua-parser: fix dependencies
Date: Mon, 30 May 2022 03:07:33 +0000
Message-ID: <175391.rc884387350@nixpkgs.nixlore.dev>
In-Reply-To: <175391.rc884386219@nixpkgs.nixlore.dev>
References: <175391@nixpkgs.nixlore.dev> <175391.rc884386219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175391#discussion_r884387350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
> @@ -9,7 +9,7 @@ buildPythonPackage rec {
>      sha256 = "0csh307zfz666kkk5idrw3crj1x8q8vsqgwqil0r1n1hs4p7ica7";
>    };
>  
> -  buildInputs = [ pyyaml ];
> +  propagatedBuildInputs = [ pyyaml ];

That was great timing 😂 

It can be used at runtime here https://github.com/ua-parser/uap-python/blob/master/ua_parser/user_agent_parser.py#L528-L530

but after taking an extra deep look at the code I don't think that is a very standard code path and we probably can remove it completely.
