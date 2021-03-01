From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging-next] Python fixes
Date: Mon, 01 Mar 2021 15:24:17 +0000
Message-ID: <114639.rc584802038@nixpkgs.nixlore.dev>
In-Reply-To: <114639.patch.b22b399e6e72@nixpkgs.nixlore.dev>
References: <114639@nixpkgs.nixlore.dev> <114639.patch.b22b399e6e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114639#discussion_r584802038
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco_classes/default.nix b/pkgs/development/python-modules/jaraco_classes/default.nix
> @@ -1,19 +1,32 @@
> [...]
> +    owner = "jaraco";
> +    repo = "jaraco.classes";
> +    rev = "v${version}";
> +    sha256 = "0wzrcsxi9gb65inayg0drm08iaw37jm1lqxhz3860i6pwjh503pr";
>    };
>  
> -  pythonNamespaces = [ "jaraco" ];
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

the `pythonNamespaces = [ "jaraco" ];` change should be added back to avoid pep420 conflicts
```
$ ls ./result/lib/python3.8/site-packages/jaraco/
__init__.py  __pycache__  classes
```
