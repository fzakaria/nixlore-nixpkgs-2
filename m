From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 20 Apr 2023 10:17:33 +0000
Message-ID: <225513.rc1172384721@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.36bf6afd42e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1172384721
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15339,6 +15339,8 @@ with pkgs;
>    julia-stable-bin = julia_18-bin;
>    julia-bin = julia-stable-bin;
>  
> +  juliaWithPackages = callPackage ../development/julia-modules { };

is there a particular reason (I did not see one while going through the code) to implement it as `juliaWithPackages` not as an attribute for the (supported julia versions) like for `python.withPackages`?
