From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: disable autoupdate
Date: Thu, 07 Sep 2023 07:59:41 +0000
Message-ID: <253669.rc1318233664@nixpkgs.nixlore.dev>
In-Reply-To: <253669.rc1317629869@nixpkgs.nixlore.dev>
References: <253669@nixpkgs.nixlore.dev> <253669.rc1317629869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253669#discussion_r1318233664
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -58,6 +58,8 @@ pythonPackages.buildPythonApplication rec {
>      pyyaml
>    ];
>  
> +  setupPyGlobalFlags = [ "build" "--disable-autoupdate" ];

Looked into it. It expands into `python setup.py build --disable-autoupdate bdist_wheel`, so it's fine.
