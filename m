From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix some places where python2 packages fail to evaluate.
Date: Sun, 05 Dec 2021 01:06:50 +0000
Message-ID: <148328.rc762496441@nixpkgs.nixlore.dev>
In-Reply-To: <148328.patch.7190813dbfbe@nixpkgs.nixlore.dev>
References: <148328@nixpkgs.nixlore.dev> <148328.patch.7190813dbfbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148328#discussion_r762496441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -12,7 +12,7 @@ with self; with super; {
>      inherit (pkgs) antlr4;
>    };
>  
> -  appleseed = toPythonModule (pkgs.appleseed.override { inherit (self) python; });
> +  appleseed = disabled super.appleseed;

If it is always disabled we can also remove it.
