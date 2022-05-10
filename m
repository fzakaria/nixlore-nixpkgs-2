From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 13:18:10 +0000
Message-ID: <172320.rc869224576@nixpkgs.nixlore.dev>
In-Reply-To: <172320.patch.86e7fa945e31@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev> <172320.patch.86e7fa945e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#discussion_r869224576
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
> @@ -34,7 +34,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ gtk3 ];
>  
> -  nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; }

```suggestion
    (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })
```
