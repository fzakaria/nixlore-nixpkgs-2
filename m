From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh: fix build
Date: Tue, 02 Aug 2022 13:02:03 +0000
Message-ID: <183913.rc935560796@nixpkgs.nixlore.dev>
In-Reply-To: <183913.patch.fa60985d57fc@nixpkgs.nixlore.dev>
References: <183913@nixpkgs.nixlore.dev> <183913.patch.fa60985d57fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183913#discussion_r935560796
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -84,6 +85,17 @@ stdenv.mkDerivation rec {
> [...]
>    mesonFlags = [ "-Dsystemd=true" "-Dcompositor=${phoc}/bin/phoc" ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/World/Phosh/phosh/-/commit/16b46e295b86cbf1beaccf8218cf65ebb4b7a6f1.patch";
> +      sha256 = "sha256-Db1OEdiI1QBHGEBs1Coi7LTF9bCScdDgxmovpBdIY/g=";
> +    })
> +    (fetchpatch {

Please add a comment "polkit-auth-agent: Scope cleanup function for PolkitAgentListener" to describe the patch.
