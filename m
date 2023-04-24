From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.catboost: 1.0.5 -> 1.1.1"
Date: Mon, 24 Apr 2023 17:52:11 +0000
Message-ID: <224873.rc1175613258@nixpkgs.nixlore.dev>
In-Reply-To: <224873.rc1175600779@nixpkgs.nixlore.dev>
References: <224873@nixpkgs.nixlore.dev> <224873.rc1175600779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224873#discussion_r1175613258
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -41,6 +42,11 @@ buildPythonPackage rec {
>    dontUseSetuptoolsCheck = true;
>    pythonImportsCheck = [ "catboost" ];
>  
> +  passthru = [
> +    # Do not update to catboost 1.1.x because the patch doesn't apply cleanly
> +    skipBulkUpdate = true;
> +  ];

Sorry, I apparently wasn't awake.  Fixed now.
