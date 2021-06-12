From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sat, 12 Jun 2021 08:23:18 +0000
Message-ID: <126458.rc650364756@nixpkgs.nixlore.dev>
In-Reply-To: <126458.rc650298885@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.rc650298885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650364756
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

I actually like the different prefixes, it reveals which code path is being followed. If anything, I would use a more obvious prefix in the other derivation, like `texlivenonfdo-`. Not for this PR of course.
