From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Mon, 25 Jan 2021 21:40:16 +0000
Message-ID: <110813.rc564061809@nixpkgs.nixlore.dev>
In-Reply-To: <110813.patch.84a097848e5b@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev> <110813.patch.84a097848e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#discussion_r564061809
X-GitHub-Login: SuperSandro2000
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

Does this format not contain pname + version or name + version?
