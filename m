From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:41:04 +0000
Message-ID: <96624.rc483212406@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.ab86760cc8ac@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.ab86760cc8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483212406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5624,6 +5638,8 @@ in {
>  
>    python_keyczar = callPackage ../development/python-modules/python_keyczar { };
>  
> +  python-keystoneclient = disabledIf (!pythonOlder "3.8") (callPackage ../development/python-modules/python-keystoneclient { });
> +

please move into expression:
```
   disabled = pythonAtLeast "3.8";
```
