From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 21 Apr 2023 06:28:12 +0000
Message-ID: <225513.rc1173353490@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172384721@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172384721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1173353490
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

Did you take a look at this PR: "https://github.com/NixOS/nixpkgs/pull/210685/files#diff-49d36bb134b21da2245f39b248e7fa295b4641094bc7e1fb41a565f738f0d957", maybe it helps.
I think you don't need to change the main derivations but create a function that adds the withPackages attribute (similar to what they do with wrap but without creating an actual wrapper).
