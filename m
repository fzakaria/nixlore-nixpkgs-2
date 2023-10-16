From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Mon, 16 Oct 2023 05:44:44 +0000
Message-ID: <260887.rc1360136854@nixpkgs.nixlore.dev>
In-Reply-To: <260887.rc1359945399@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.rc1359945399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1360136854
X-GitHub-Login: drupol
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

Hello colleagues!

I'm a bit away from reviewing and stuff because of a massive load of work and personal stuff. 

I usually advise the `finalAttrs` pattern indeed but I'm not aware of any performance issue.

And even if it has some impact on perf, I would still recommend it since the `rec` implementation is more like a hack to me.

Anyway, I'll let you decide what to do in this PR which looks legit to me.

Cheers
