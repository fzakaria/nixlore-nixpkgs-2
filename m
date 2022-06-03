From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtiff: 4.3.0 -> 4.4.0
Date: Fri, 03 Jun 2022 20:40:30 +0000
Message-ID: <175986.rc889332715@nixpkgs.nixlore.dev>
In-Reply-To: <175986.rc888443633@nixpkgs.nixlore.dev>
References: <175986@nixpkgs.nixlore.dev> <175986.rc888443633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175986#discussion_r889332715
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>    # Ensure that the bundled libraries are not used at all
>    prePatch = "rm -rf Source/Lib* Source/OpenEXR Source/ZLib";

I changed this back to `prePatch` because this failed since there's already a `postPatch`. I don't know enough about what these were intended to do to know if they should be merged into one postPatch.
