From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Sun, 15 Oct 2023 23:42:00 +0000
Message-ID: <260887.rc1359974308@nixpkgs.nixlore.dev>
In-Reply-To: <260887.rc1359945399@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.rc1359945399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1359974308
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -97,12 +98,29 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.docs = stdenv.mkDerivation {
> +    pname = "gnucash-docs";
> +    inherit (finalAttrs) version;
> +
> +    src = fetchFromGitHub {
> +      owner = "Gnucash";
> +      repo = "gnucash-docs";
> +      rev = finalAttrs.version;

Can you provide a list of _objectively_ good reasons?

EDIT:
Let's do even better:
@drupol is way more interested in spreading the word of "`finalAttrs` over `rec`" than me.
Explain to they what are those good reasons.
