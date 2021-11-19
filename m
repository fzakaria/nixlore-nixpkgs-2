From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: mark broken for darwin
Date: Fri, 19 Nov 2021 15:58:39 +0000
Message-ID: <146355.rc753320525@nixpkgs.nixlore.dev>
In-Reply-To: <146355.patch.b3c72ce7c67b@nixpkgs.nixlore.dev>
References: <146355@nixpkgs.nixlore.dev> <146355.patch.b3c72ce7c67b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146355#discussion_r753320525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -45,6 +46,7 @@ rustPlatform.buildRustPackage rec {
>    cargoSha256 = "sha256-yjTrWoqIKoRV4oZQ0mfTGrIGmm89AaKJd16WL1Ozhnw=";
>  
>    nativeBuildInputs = [
> +    perl

If we only need perl on darwin which I think is the case since I never needed it when building for linux, please add it only conditional when we build on darwin.
