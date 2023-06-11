From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: generate "fixed-hashes.nix" from Nixpkgs attribute
Date: Sun, 11 Jun 2023 20:10:15 +0000
Message-ID: <223104.rc1225916138@nixpkgs.nixlore.dev>
In-Reply-To: <223104.rc1225904507@nixpkgs.nixlore.dev>
References: <223104@nixpkgs.nixlore.dev> <223104.rc1225904507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223104#discussion_r1225916138
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -155,13 +154,24 @@ let
> [...]
> +  # map: name -> fixed-output hash
> +  fixedHashes = lib.optionalAttrs useFixedHashes (import ./fixed-hashes.nix);
> +
> +  # NOTE: the fixed naming scheme must match generated-fixed-hashes.nix
> +  # name for the URL
> +  mkURLName = { pname, tlType, ... }: pname + lib.optionalString (tlType != "run" && tlType != "tlpkg") ".${tlType}";
> +  # name + revision for the fixed output hashes
> +  mkFixedName = { revision, extraRevision ? "", ... }@attrs: mkURLName attrs + ".r${toString revision}${extraRevision}";

Oh my, I forgot the `tlpkg` in all the *other* relevant places. Fixed now, I hope (the tlpkg hashes popped up in the new `fixed-hashes.nix` and I get exceptions if I omit one, so it should be good).
