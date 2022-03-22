From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Tue, 22 Mar 2022 14:53:11 +0000
Message-ID: <164712.rc832290634@nixpkgs.nixlore.dev>
In-Reply-To: <164712.rc832272285@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.rc832272285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r832290634
X-GitHub-Login: rehno-lindeque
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

I meant to drop this, thanks
