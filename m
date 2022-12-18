From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.25.76 -> 1.27.38
Date: Sun, 18 Dec 2022 18:33:53 +0000
Message-ID: <205384.rc1051646327@nixpkgs.nixlore.dev>
In-Reply-To: <205384.rc1051631236@nixpkgs.nixlore.dev>
References: <205384@nixpkgs.nixlore.dev> <205384.rc1051631236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205384#discussion_r1051646327
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -1,50 +1,57 @@
> [...]
> +  pythonImportsCheck = [
> +    "boto3"
> +  ];
>  
> -  meta = {
> +  disabledTestPaths = [
> +    # Integration tests require networking
> +    "tests/integration"

Added to disabledTestPaths of pkgs/development/python-modules/moto/default.nix
