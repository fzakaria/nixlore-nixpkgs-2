From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 16 Dec 2021 19:10:40 +0000
Message-ID: <147077.rc770845779@nixpkgs.nixlore.dev>
In-Reply-To: <147077.rc767178766@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.rc767178766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r770845779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -78,6 +78,87 @@ rec {
> [...]
> +              mapAttrs (name: value: go (prefixLength + 1) value (input.${name} or {})) nested
> +            else
> +              let updatePath = (head split.wrong).path; in
> +              throw
> +              ( "updateManyAttrPaths: Path ${showAttrPath updatePath} needs to "
> +              + "be updated, but path ${showAttrPath (take prefixLength updatePath)} "
> +              + "of the given input is not an attribute set and therefore "
> +              + "can't be recursed into");

Updates to attributes that are missing are not ignored, or do you mean something else?
