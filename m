From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Sat, 11 Dec 2021 18:06:05 +0000
Message-ID: <147077.rc767178779@nixpkgs.nixlore.dev>
In-Reply-To: <147077.rc767178766@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.rc767178766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r767178779
X-GitHub-Login: roberth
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

Though it's weird that missing ones are ignored.
