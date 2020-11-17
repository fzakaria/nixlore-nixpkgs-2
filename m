From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] batik: 1.6 -> 1.13
Date: Tue, 17 Nov 2020 02:43:35 +0000
Message-ID: <103838.rc524848895@nixpkgs.nixlore.dev>
In-Reply-To: <103838.patch.26fa0edfd993@nixpkgs.nixlore.dev>
References: <103838@nixpkgs.nixlore.dev> <103838.patch.26fa0edfd993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103838#discussion_r524848895
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/batik/default.nix b/pkgs/applications/graphics/batik/default.nix
> @@ -1,25 +1,19 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "batik-1.6";
> +stdenv.mkDerivation rec {
> +  pname = "batik";
> +  version = "1.13";
> +
>    builder = ./builder.sh;

FYI I think this could probably just be an `installPhase` now. I suspect there are historical reasons why a builder script was used, but this style is kind of unusual and unnecessary for simple derivations like this.

If you feel like it please address it in this PR (as a separate commit, preferably). I don't think it should block this merge though, so feel free to push back.
