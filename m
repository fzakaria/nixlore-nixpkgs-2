From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Mon, 07 Feb 2022 21:26:50 +0000
Message-ID: <131891.rc801071955@nixpkgs.nixlore.dev>
In-Reply-To: <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r801071955
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -815,6 +817,11 @@ with pkgs;
>      substitutions = { inherit (binutils) targetPrefix; };
>    } ../build-support/setup-hooks/fix-darwin-dylib-names.sh;
>  
> +  writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write.nix { };

To help a bit with navigating the source code:
```suggestion
  writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
```
