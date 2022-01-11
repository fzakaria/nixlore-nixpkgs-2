From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: force the user to set system.stateVersion
Date: Tue, 11 Jan 2022 10:01:56 +0000
Message-ID: <149877.rc781989657@nixpkgs.nixlore.dev>
In-Reply-To: <149877.patch.5343839b2961@nixpkgs.nixlore.dev>
References: <149877@nixpkgs.nixlore.dev> <149877.patch.5343839b2961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149877#discussion_r781989657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -26,14 +26,16 @@ let
> [...]
>  
>  
>    versionModule =
> -    { system.nixos.versionSuffix = versionSuffix;
> +    {
> +      system.nixos.versionSuffix = versionSuffix;
>        system.nixos.revision = nixpkgs.rev or nixpkgs.shortRev;
> +      system.stateVersion = mkForce "21.04";

21.04?
