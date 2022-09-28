From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Wed, 28 Sep 2022 19:32:06 +0000
Message-ID: <192370.rc982789110@nixpkgs.nixlore.dev>
In-Reply-To: <192370.rc982771246@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev> <192370.rc982771246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#discussion_r982789110
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/beta.nix b/pkgs/applications/misc/1password-gui/beta.nix
> @@ -58,7 +59,8 @@ in stdenv.mkDerivation rec {
>          sha256 = "0vqrcwn5y350g91w3kh8n43gw21kck1cwim92dw9i0xxxch91hrg";
>        };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper wrapGAppsHook ];

The beta derivation is missing the `dontWrapGApps` line that default has.
