From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 22 Dec 2022 17:51:54 +0000
Message-ID: <206179.rc1055712231@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1049177658@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1049177658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1055712231
X-GitHub-Login: infinisil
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

I don't think `generateText` is needed, see https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1055695593
