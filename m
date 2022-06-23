From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmigemo: pull upstream fixes for parallel build
Date: Thu, 23 Jun 2022 06:48:31 +0000
Message-ID: <178642.rc904640585@nixpkgs.nixlore.dev>
In-Reply-To: <178642.rc904506911@nixpkgs.nixlore.dev>
References: <178642@nixpkgs.nixlore.dev> <178642.rc904506911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178642#discussion_r904640585
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/cmigemo/default.nix b/pkgs/tools/text/cmigemo/default.nix
> @@ -23,7 +23,27 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> -  patches = [ ./no-http-tool-check.patch ];
> +  patches = [
> +    ./no-http-tool-check.patch
> +
> +    # Pending upstream inclusion patches to support parallel build and install:
> +    #   https://github.com/koron/cmigemo/pull/29

Good point! Dropped separate path fetching and updated to latest `master`. While at it dropped unused `fetchurl` parameter.
