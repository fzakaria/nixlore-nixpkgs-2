From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.7.0 -> 1.8.0
Date: Wed, 23 Dec 2020 19:08:38 +0000
Message-ID: <107442.rc548150841@nixpkgs.nixlore.dev>
In-Reply-To: <107442.rc547733075@nixpkgs.nixlore.dev>
References: <107442@nixpkgs.nixlore.dev> <107442.rc547733075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107442#discussion_r548150841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -26,13 +26,22 @@ stdenv.mkDerivation rec {
>      zcat Payload | cpio -i
>    '';
>  
> +  dontStrip = stdenv.isDarwin;
> +
> +  postPhases = [ "postInstall" ];

That is because installPhase is overwritten and not calling pre and post hooks.
