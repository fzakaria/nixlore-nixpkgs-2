From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.yq: remove, move to yq package
Date: Thu, 28 Oct 2021 12:49:22 +0000
Message-ID: <143366.rc738355382@nixpkgs.nixlore.dev>
In-Reply-To: <143366.rc738352797@nixpkgs.nixlore.dev>
References: <143366@nixpkgs.nixlore.dev> <143366.rc738352797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143366#discussion_r738355382
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -45,7 +45,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "yq" ];
>  
> -  passthru.tests = { inherit (nixosTests) yq; };
> +  # Small smoke test, used to be a whole NixOS test which was overkill
> +  postInstall = ''

Yeah, should probably use that
