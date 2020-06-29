From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{confuse,mediafile}: init
Date: Mon, 29 Jun 2020 21:20:57 +0000
Message-ID: <91789.rc447261061@nixpkgs.nixlore.dev>
In-Reply-To: <91789.patch.57cb68771f73@nixpkgs.nixlore.dev>
References: <91789@nixpkgs.nixlore.dev> <91789.patch.57cb68771f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91789#discussion_r447261061
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -936,6 +938,8 @@ in {
>  
>    maxminddb = callPackage ../development/python-modules/maxminddb { };
>  
> +  mediafile = disabledIf (!isPy3k) (callPackage ../development/python-modules/mediafile { });

move disable logic into the expression (this is specific to `buildPythonX`)
```suggestion
  mediafile = callPackage ../development/python-modules/mediafile { };
```
