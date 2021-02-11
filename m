From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.6.1196 -> 1.9.8.1344
Date: Thu, 11 Feb 2021 00:50:37 +0000
Message-ID: <112517.rc574188466@nixpkgs.nixlore.dev>
In-Reply-To: <112517.patch.cfbab142df73@nixpkgs.nixlore.dev>
References: <112517@nixpkgs.nixlore.dev> <112517.patch.cfbab142df73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112517#discussion_r574188466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -1,41 +1,51 @@
> [...]
> -in stdenv.mkDerivation {
> -  pname = "squeezelite";
> +  name = "squeezelite${optionalString pulseSupport "-pulse"}";
>  
> +in
> +stdenv.mkDerivation {
> +  # the nixos module expects the pname to be identical to the binary name
> +  pname = name;

I am somewhat sure that this will break updates for nix-env.
