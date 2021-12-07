From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix some places where python2 packages fail to evaluate.
Date: Tue, 07 Dec 2021 21:28:07 +0000
Message-ID: <148328.rc764374993@nixpkgs.nixlore.dev>
In-Reply-To: <148328.rc762496441@nixpkgs.nixlore.dev>
References: <148328@nixpkgs.nixlore.dev> <148328.rc762496441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148328#discussion_r764374993
X-GitHub-Login: tomprince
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

It is *not* disabled on python3. This is (as far as I can tell) the way it was suggested to me that I disable a package only on python2 in  #148329 (based on the existing examples in this file).
