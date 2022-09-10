From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.flask-wtf: fix failing build
Date: Sat, 10 Sep 2022 20:27:18 +0000
Message-ID: <190680.rc967699595@nixpkgs.nixlore.dev>
In-Reply-To: <190680.rc967684070@nixpkgs.nixlore.dev>
References: <190680@nixpkgs.nixlore.dev> <190680.rc967684070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190680#discussion_r967699595
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
> @@ -32,10 +32,14 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = [
> +    "test_set_default_message_language"

> Arguably you could just pull your fix as a patch, we may forget to ever remove the test disablement.

Thanks for the review.
I removed this disabled test and use the fix as a patch in the package.
