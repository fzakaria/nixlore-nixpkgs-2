From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sat, 22 Apr 2023 19:20:18 +0000
Message-ID: <206763.rc1174452975@nixpkgs.nixlore.dev>
In-Reply-To: <206763.patch.671f7556b236@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev> <206763.patch.671f7556b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1174452975
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -198,9 +211,22 @@ let
> [...]
>    tl // {
> -    inherit bin combine tlpdb-nix;
> +
> +    tlpdb = {
> +      # nested in an attribute set to prevent them from appearing in search
> +      nix = tlpdbNix;
> +      xz = tlpdbxz;
> +      inherit version;

I am undecided about this line – should we or should we not expose the `version` attribute set? The details are somewhat available already from `extraVersion`.
