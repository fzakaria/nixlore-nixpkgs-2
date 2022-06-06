From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python310Packages.flask-restful: remove condition from patch"
Date: Mon, 06 Jun 2022 18:45:36 +0000
Message-ID: <176586.rc890437120@nixpkgs.nixlore.dev>
In-Reply-To: <176586.patch.5bcc4204730e@nixpkgs.nixlore.dev>
References: <176586@nixpkgs.nixlore.dev> <176586.patch.5bcc4204730e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176586#discussion_r890437120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restful/default.nix b/pkgs/development/python-modules/flask-restful/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>      hash = "sha256-zOxlC4NdSBkhOMhTKa4Dc15s7VjpstnCFG1shMBvpT4=";
>    };
>  
> -  patches = [
> +  patches = lib.optionals (lib.versionAtLeast werkzeug.version "2.1.0") [

You should have added a comment why we want to keep this because right now it is not clear and since werkezeug is version 2.1.2 this could normally be dropped right away.

Also for overwrites we should probably set patches to ``[]`` instead of adding conditional patches.
