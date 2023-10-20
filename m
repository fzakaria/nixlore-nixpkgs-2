From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Fri, 20 Oct 2023 06:48:33 +0000
Message-ID: <260887.rc1366545598@nixpkgs.nixlore.dev>
In-Reply-To: <260887.rc1359945399@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.rc1359945399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1366545598
X-GitHub-Login: nevivurn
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

Hi @Atemu, it seems like others have addressed why they think `finalAttrs` makes sense here, and I tend to agree. Would you still be strongly opposed to the `finalAttrs` change?

Also minor correction, the first draft already had the `finalAttrs` change, but I misspelled it as `oldAttrs`. AndersonTorres's review was correcting the typo, not recommending `finalAttrs` (I had already done that).
