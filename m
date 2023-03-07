From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Tue, 07 Mar 2023 15:20:12 +0000
Message-ID: <206179.rc1128037752@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055710901@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055710901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1128037752
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -131,8 +141,20 @@ rec {
> [...]
> +        filterSections = keepAttrs: lib.filterAttrs (_: val: lib.isAttrs val == keepAttrs) transformedValue;
> +
> +        genArgs = (removeAttrs args ["globalSection" "listToValue"]);
> +      in
> +        if globalSection then
> +          lib.generators.toINIWithGlobalSection genArgs {
> +            globalSection = filterSections false;
> +            sections = filterSections true;

Sounds like a plan!  
I'll still do that as another MR just to keep this one moving, and will link back to this discussion when I create it.
