From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: take care not to pull in module sources as runtime deps
Date: Fri, 20 May 2022 16:02:44 +0000
Message-ID: <173721.rc878307392@nixpkgs.nixlore.dev>
In-Reply-To: <173721.patch.ecb166b3e389@nixpkgs.nixlore.dev>
References: <173721@nixpkgs.nixlore.dev> <173721.patch.ecb166b3e389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173721#discussion_r878307392
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -158,9 +158,16 @@ stdenv.mkDerivation {
> [...]
> +
> +  disallowedReferences = map (m: m.src) modules;
> +
> +  postInstall =
> +    let
> +      noSourceRefs = lib.concatMapStrings (m: "remove-references-to -t ${m.src} $out/sbin/nginx\n") modules;
> +    in noSourceRefs + (if postInstall != null then postInstall else ''
> +      mv $out/sbin $out/bin

why is this needed?
