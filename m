From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: re-pack, switch from bash to go
Date: Sat, 13 Jun 2020 00:28:08 +0000
Message-ID: <90198.rc439688117@nixpkgs.nixlore.dev>
In-Reply-To: <90198.patch.a89e9a2eecaf@nixpkgs.nixlore.dev>
References: <90198@nixpkgs.nixlore.dev> <90198.patch.a89e9a2eecaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90198#discussion_r439688117
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubectx/default.nix b/pkgs/development/tools/kubectx/default.nix
> @@ -13,20 +11,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = [ makeWrapper ];
> -
> -  dontBuild = true;
> -  doCheck = false;
> +  goPackagePath = "github.com/ahmetb/kubectx";
> +  vendorSha256 = "168hfdc2rfwpz2ls607bz5vsm1aw4brhwm8hmbiq1n1l2dn2dj0y";

if you do the installShellCompleltion:
```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
