From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 19:26:40 +0000
Message-ID: <131258.rc676035671@nixpkgs.nixlore.dev>
In-Reply-To: <131258.patch.c3778dc4d828@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.patch.c3778dc4d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r676035671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -47,6 +49,8 @@ python.pkgs.buildPythonApplication rec {
>      yamllint
>    ];
>  
> +  makeWrapperArgs = ["--prefix" "PATH" ":" (lib.makeBinPath [ apksigner ])];

```suggestion
  makeWrapperArgs = [ "--prefix" "PATH" ":" "${lib.makeBinPath [ apksigner ]}" ];
```
