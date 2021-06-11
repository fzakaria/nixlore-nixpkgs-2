From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Fri, 11 Jun 2021 22:46:28 +0000
Message-ID: <126458.rc650298885@nixpkgs.nixlore.dev>
In-Reply-To: <126458.patch.54cd3b840d40@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.patch.54cd3b840d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650298885
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -121,36 +121,31 @@ let
> [...]
>        fetchurl {
> -        inherit urls;
> -        sha1 = if fixedHash == null then throw "TeX Live package ${tlName} is missing hash!"
> -          else fixedHash;
> -        name = tlName;
> +        inherit passthru urls;
> +        sha1 = fixedHash;
> +        name = "texlive-${tlName}";

I now understand that the `texlive-` prefix is just to help `fixHashes.awk` do the work, so it shouldn't be added here. I will remove it before the final squash.
