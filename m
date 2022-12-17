From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 00:15:22 +0000
Message-ID: <206179.rc1051253687@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1049177658@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1049177658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051253687
X-GitHub-Login: RaitoBezarius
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

In order to remove `extraConfig`, we need to deprecate it at least for one release cycle. I don't recall if this has been done or not.

Under the assumption, we cannot, I feel like having this `extraConfig` is a bit much, but I would defer to @roberth @infinisil who may have better opinions on this.
