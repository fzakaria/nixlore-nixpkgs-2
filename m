From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxctl: 3.70.1 -> 3.71.0
Date: Fri, 26 Aug 2022 23:36:38 +0000
Message-ID: <183286.rc956498813@nixpkgs.nixlore.dev>
In-Reply-To: <183286.rc956495020@nixpkgs.nixlore.dev>
References: <183286@nixpkgs.nixlore.dev> <183286.rc956495020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183286#discussion_r956498813
X-GitHub-Login: stehessel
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

`1.17` is still the version of the upstream release (see https://github.com/stackrox/stackrox/blob/master/EXPECTED_GO_VERSION). But should be fine to unpin if it builds.
