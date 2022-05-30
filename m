From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask-restful: remove condition from patch
Date: Mon, 30 May 2022 16:16:20 +0000
Message-ID: <175416.rc884969269@nixpkgs.nixlore.dev>
In-Reply-To: <175416.rc884512168@nixpkgs.nixlore.dev>
References: <175416@nixpkgs.nixlore.dev> <175416.rc884512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175416#discussion_r884969269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>      hash = "sha256-zOxlC4NdSBkhOMhTKa4Dc15s7VjpstnCFG1shMBvpT4=";
>    };
>  
> -  patches = lib.optionals (lib.versionAtLeast werkzeug.version "2.1.0") [

Normally we don't consider such cases at all in ``pkgs/development/python-modules`` and remove workarounds as soon as an update lands. I also don't think we should do that because it increases maintenance.
