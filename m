From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix UB in diff gutter
Date: Mon, 14 Aug 2023 22:59:04 +0000
Message-ID: <249163.rc1294043520@nixpkgs.nixlore.dev>
In-Reply-To: <249163.rc1294014786@nixpkgs.nixlore.dev>
References: <249163@nixpkgs.nixlore.dev> <249163.rc1294014786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249163#discussion_r1294043520
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -14,6 +14,10 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-/LCtfyDAA2JuioBD/CDMv6OOxM0B9A3PpuVP/YY5oF0=";
>  
> +  patches = [
> +    ./7227-fix-UB-diff-gutter.patch

I didn't know `fetchpatch` existed, should I change it to use that?
