From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.9.4 -> 1.9.6
Date: Sat, 04 Jul 2020 14:47:41 +0000
Message-ID: <92001.rc449779114@nixpkgs.nixlore.dev>
In-Reply-To: <92001.rc449778960@nixpkgs.nixlore.dev>
References: <92001@nixpkgs.nixlore.dev> <92001.rc449778960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92001#discussion_r449779114
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
> @@ -19,6 +23,9 @@ python3Packages.buildPythonApplication rec {
>      pytest-flake8
>    ];
>  
> +  # indirect dependency ZConfig (from ZODB) does not support Python 3.8
> +  disabled = python3Packages.pythonAtLeast "3.8";
> +

this will also cause the python38 version to fail, so this is completely uneeded, also vulnix is explicitly passed python37.
```
[07:46:36] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A python3Packages.zconfig
error: ZConfig-3.5.0 not supported for interpreter python3.8
```
```suggestion
```
