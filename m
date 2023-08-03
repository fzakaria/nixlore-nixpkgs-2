From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 11:49:26 +0000
Message-ID: <246943.rc1283086729@nixpkgs.nixlore.dev>
In-Reply-To: <246943.rc1283012898@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev> <246943.rc1283012898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#discussion_r1283086729
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "sharkdp";
> -    repo = pname;
> +    repo = "bat";

I believe this is still valid, even without `finalAttrs` pattern. If one needs to overrides `pname`, it will also have an impact on the `src`. This change is preventing that.
