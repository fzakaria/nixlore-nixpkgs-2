From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Sun, 02 Oct 2022 15:04:46 +0000
Message-ID: <193600.rc985252630@nixpkgs.nixlore.dev>
In-Reply-To: <193600.rc985252158@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev> <193600.rc985252158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#discussion_r985252630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -85,6 +85,8 @@ in rec {
>  
>    tested = let
>      onSupported = x: map (system: "${x}.${system}") supportedSystems;
> +    onSystems = systems: x: map (system: "${x}.${system}")
> +        (pkgs.lib.intersectLists systems (supportedSystems ++ limitedSupportedSystems));

So just this line?
```nix
        (pkgs.lib.intersectLists systems supportedSystems);
```
