From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxctl: 3.70.1 -> 3.71.0
Date: Fri, 26 Aug 2022 23:34:01 +0000
Message-ID: <183286.rc956498283@nixpkgs.nixlore.dev>
In-Reply-To: <183286.rc956495020@nixpkgs.nixlore.dev>
References: <183286@nixpkgs.nixlore.dev> <183286.rc956495020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183286#discussion_r956498283
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29242,7 +29242,9 @@ with pkgs;
>  
>    qemacs = callPackage ../applications/editors/qemacs { };
>  
> -  roxctl = callPackage ../applications/networking/cluster/roxctl { };
> +  roxctl = callPackage ../applications/networking/cluster/roxctl {
> +    buildGoModule = buildGo117Module;

It builds and runs with current go on darwin/linux so I'm removing it in: https://github.com/NixOS/nixpkgs/pull/188445
