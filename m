From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.publicsuffix2: restore original version number
Date: Tue, 16 May 2023 12:04:37 +0000
Message-ID: <231610.rc1195060572@nixpkgs.nixlore.dev>
In-Reply-To: <231610.rc1194007032@nixpkgs.nixlore.dev>
References: <231610@nixpkgs.nixlore.dev> <231610.rc1194007032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231610#discussion_r1195060572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/publicsuffix2/default.nix b/pkgs/development/python-modules/publicsuffix2/default.nix
> @@ -1,13 +1,15 @@
> [...]
> -  version = "2.2019-12-21";
> +  version = lib.replaceStrings ["-"] [""] tagVersion;
>  
>    src = fetchFromGitHub {
>      owner = "nexB";
>      repo = "python-publicsuffix2";
> -    rev = "release-${version}";
> +    rev = "release-${tagVersion}";

The package uses the none dottet internal, so we are just going to use that one https://github.com/nexB/python-publicsuffix2/blob/develop/setup.py#L85
