From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.flask-wtf: fix failing build
Date: Sat, 10 Sep 2022 17:54:47 +0000
Message-ID: <190680.rc967684070@nixpkgs.nixlore.dev>
In-Reply-To: <190680.patch.7083952d2b6c@nixpkgs.nixlore.dev>
References: <190680@nixpkgs.nixlore.dev> <190680.patch.7083952d2b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190680#discussion_r967684070
X-GitHub-Login: SuperSandro2000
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

Please add a comment why this test is disabled
