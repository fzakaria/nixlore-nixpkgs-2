From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Sat, 19 Mar 2022 08:35:12 +0000
Message-ID: <164712.rc830458168@nixpkgs.nixlore.dev>
In-Reply-To: <164712.patch.ad2e516c0991@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.patch.ad2e516c0991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r830458168
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/bin.nix b/pkgs/development/python-modules/pytorch/bin.nix
> @@ -28,7 +29,7 @@ in buildPythonPackage {
>  
>    format = "wheel";
>  
> -  disabled = !(isPy37 || isPy38 || isPy39);
> +  disabled = !(isPy37 || isPy38 || isPy39 || (isPy310 && stdenv.isLinux));

Once/before this PR is ready please add a comment accompanying this change explaining why this combo is disabled with a link to the relevant PR/issue.
