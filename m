From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: generate "fixed-hashes.nix" from Nixpkgs attribute
Date: Sun, 11 Jun 2023 19:27:14 +0000
Message-ID: <223104.rc1225904507@nixpkgs.nixlore.dev>
In-Reply-To: <223104.patch.5ef2470f1523@nixpkgs.nixlore.dev>
References: <223104@nixpkgs.nixlore.dev> <223104.patch.5ef2470f1523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223104#discussion_r1225904507
X-GitHub-Login: apfelkuchen6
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

this picks the same name for "run" and for "tlpkg" packages, which ultimately results in the tlpkg packages being replaced by dupicates of the run packages.
