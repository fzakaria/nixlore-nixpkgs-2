From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] fetchFromGitHub: normalize the revision to be consistent with fetchgit when fetchzip is used
Date: Thu, 05 Dec 2024 16:40:04 +0000
Message-ID: <257099.rc1871728184@nixpkgs.nixlore.dev>
In-Reply-To: <257099.patch.29b9a8f8af19@nixpkgs.nixlore.dev>
References: <257099@nixpkgs.nixlore.dev> <257099.patch.29b9a8f8af19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257099#discussion_r1871728184
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -46,12 +46,18 @@ let
>  
>    gitRepoUrl = "${baseUrl}.git";
>  
> +  newRev =
> +    if lib.hasPrefix "refs/" rev || builtins.match "^[0-9a-f]+$" rev != null then
> +      rev
> +    else
> +      "refs/tags/${rev}";

#355973 was just merged with a different approach (add a new, preferred, `tag` parameter)
