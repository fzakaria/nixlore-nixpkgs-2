From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build
Date: Wed, 05 May 2021 12:45:17 +0000
Message-ID: <121796.rc626531431@nixpkgs.nixlore.dev>
In-Reply-To: <121796.patch.387258853754@nixpkgs.nixlore.dev>
References: <121796@nixpkgs.nixlore.dev> <121796.patch.387258853754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121796#discussion_r626531431
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -18,7 +18,9 @@ python3.pkgs.buildPythonApplication rec {
> 
>    prePatch = ''
>      substituteInPlace setup.cfg \
> +        --replace "singledispatch>=3.4.0.0,<3.5.0.0" "" \

Why did you remove this version constraint completely?
