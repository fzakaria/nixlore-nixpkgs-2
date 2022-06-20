From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 12:51:47 +0000
Message-ID: <177578.rc901628839@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156804@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901628839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -19,30 +19,48 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (self:
> +{
>    pname = "godot";
>    version = "3.4.4";
>  
> +  name = "${self.pname}-${self.version}";
> +

This can and should be done like ``${pname}-${version}`` but name self.name is not even used here.
