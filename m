From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Thu, 03 Aug 2023 16:30:10 +0000
Message-ID: <231940.rc1283448179@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.44930c1d8f19@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.44930c1d8f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1283448179
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs/no-legacy.nix b/nixos/modules/misc/nixpkgs/no-legacy.nix
> @@ -0,0 +1,39 @@
> [...]
> +*/
> +
> +{ config, lib, ... }:
> +
> +{
> +  disabledModules = [
> +    # This replaces the traditional nixpkgs module
> +    ../nixpkgs.nix

That module has other imports that would also get removed: https://github.com/NixOS/nixpkgs/blob/4f51d81b0aa49bb87e55c3cc12e3e7bd7670ebb0/nixos/modules/misc/nixpkgs.nix#L99-L103
