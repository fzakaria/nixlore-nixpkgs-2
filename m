From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fuzzel: update dependencies; add optional flags and switch to fetchFromGitea
Date: Sun, 08 Aug 2021 03:20:27 +0000
Message-ID: <133078.rc684707280@nixpkgs.nixlore.dev>
In-Reply-To: <133078.rc684706586@nixpkgs.nixlore.dev>
References: <133078@nixpkgs.nixlore.dev> <133078.rc684706586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133078#discussion_r684707280
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -1,22 +1,76 @@
> [...]
> +, librsvg
> +, libpng
> +}:
> +
> +let
> +  # Courtesy of sternenseemann and FRidh, commit c9a7fdfcfb420be8e0179214d0d91a34f5974c54
> +  mesonFeatureFlag = opt: b:
> +    "-D${opt}=${if b then "enabled" else "disabled"}";

fixed, thanks
