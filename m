From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Wed, 27 Jan 2021 22:37:18 +0000
Message-ID: <110813.rc565685985@nixpkgs.nixlore.dev>
In-Reply-To: <110813.rc564061809@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev> <110813.rc564061809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#discussion_r565685985
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
> @@ -1,16 +1,21 @@
> [...]
>  
>  let
> -
> -  packageName = with lib; concatStrings (map (entry: (concatStrings (mapAttrsToList (key: value: "${key}-${value}") entry))) (importJSON ./package.json));
> +  src = fetchFromGitHub {
> +    owner = "dvallin";
> +    repo = "spacegun";
> +    rev = "v0.3.3";

this is not a version of derivation but fetchFromGithub argument. Are you sure this comment is relevant here?
