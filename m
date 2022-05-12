From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix wrapper arguments escaping
Date: Thu, 12 May 2022 12:27:38 +0000
Message-ID: <171836.rc871317312@nixpkgs.nixlore.dev>
In-Reply-To: <171836.patch.545a1eddcdd1@nixpkgs.nixlore.dev>
References: <171836@nixpkgs.nixlore.dev> <171836.patch.545a1eddcdd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171836#discussion_r871317312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
> @@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = optionalString (tiffSupport || jpgSupport) ''
>      gappsWrapperArgs+=(
> -      --prefix PATH : ${runtimePath}
> +      --prefix PATH : ${lib.escapeShellArg runtimePath}

Escaping shouldn't hurt but this is always set.
