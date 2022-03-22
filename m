From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Tue, 22 Mar 2022 14:39:35 +0000
Message-ID: <164712.rc832272285@nixpkgs.nixlore.dev>
In-Reply-To: <164712.r917371352@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.r917371352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r832272285
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,8 +30,7 @@
>    isPy3k, pythonOlder }:
>  
>  # assert that everything needed for cuda is present and that the correct cuda versions are used
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> -                        in majorIs == "9" || majorIs == "10" || majorIs == "11");
> +assert !cudaSupport || lib.versionAtLeast cudatoolkit.version "10.2.0";

It is an assertion of pytorch derivation, not pytorch-bin. I don't think it's necessary to put it back.
