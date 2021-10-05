From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ms-python.python: fix #139813 and #137314 (lttng-ust and libstdc++ errors)
Date: Tue, 05 Oct 2021 12:28:47 +0000
Message-ID: <140564.rc722189598@nixpkgs.nixlore.dev>
In-Reply-To: <140564.rc722024754@nixpkgs.nixlore.dev>
References: <140564@nixpkgs.nixlore.dev> <140564.rc722024754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140564#discussion_r722189598
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14507,6 +14507,16 @@ with pkgs;
> [...]
>    lttng-ust = callPackage ../development/tools/misc/lttng-ust { };
>  
> +  lttng-ust-2-10 = (lttng-ust.override {
> +    liburcu = liburcu-0-12;
> +  }).overrideAttrs (oldAttrs: rec {
> +    version = "2.10.5";
> +    src = fetchurl {
> +      url = "https://lttng.org/files/lttng-ust/${oldAttrs.pname}-${version}.tar.bz2";

Done. Included in `aa62a2f7926e01d534f0dfcd9e7701cb6721ea7a`.
