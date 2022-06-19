From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:04:24 +0000
Message-ID: <177578.rc901168865@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156804@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901168865
X-GitHub-Login: Rotaerk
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

This was necessary to allow something else to refer to the full name.  The derivation's `name` may be set to pname-version in the final result, but as far as I can tell, that final name can't be referenced from within the attrset given to mkDerivation.  Setting it here allows `self.name` to be referenced.

That said, I think I removed the reference to `self.name` that I had, so it's not needed anymore...  I can remove it.
