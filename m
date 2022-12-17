From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 00:30:33 +0000
Message-ID: <206179.rc1051264200@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1049177658@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1049177658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051264200
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -92,6 +92,10 @@ rec {
>      # Alternative to listsAsDuplicateKeys, converts list to non-list
>      # listToValue :: [IniAtom] -> IniAtom
>      listToValue ? null,
> +    # Allows atoms directly at the root
> +    globalSection ? false,
> +    # Appended to generated text
> +    extraConfig ? null, # null or string

Yeah definitely understand we'd want to deprecate it first. So I think the `generateText` is the best realistic approach and would appreciate feedback on it.  
@infinisil is probably one the best people to do so, thanks for mentioning them!
