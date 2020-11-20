From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Fri, 20 Nov 2020 23:50:15 +0000
Message-ID: <104405.rc528028797@nixpkgs.nixlore.dev>
In-Reply-To: <104405.patch.2b6381b2a794@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev> <104405.patch.2b6381b2a794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#discussion_r528028797
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco_collections/default.nix b/pkgs/development/python-modules/jaraco_collections/default.nix
> @@ -10,6 +10,8 @@ buildPythonPackage rec {
>      sha256 = "be570ef4f2e7290b757449395238fa63d70a9255574624e73c5ff9f1ee554721";
>    };
>  
> +  pythonNamespaces = [ "jaraco" ];

I  think this would fix the error I was seeing, without needing the change to `python-namespaces-hook.sh`, since for these packages the `__pycache__/__init__*` expands to only one file.

There are packages that have multiple `__init__*` files, but I'm not sure they are ceph dependencies.

If they are not, it might be faster to merge the ceph fixes straight to `master`, and only send the `python-namespaces-hook` fix through `staging`.
