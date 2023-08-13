From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deck: add updateScript
Date: Sun, 13 Aug 2023 08:04:44 +0000
Message-ID: <248533.rc1292709244@nixpkgs.nixlore.dev>
In-Reply-To: <248533.rc1292681502@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev> <248533.rc1292681502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533#discussion_r1292709244
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -23,6 +23,8 @@ in buildGoModule rec {
>  
>    vendorHash = "sha256-jhLZvusYpX5fW1NCmJtwE/p9/wTwzA2hbwt657VsZts=";
>  
> +  passthru.updateScript = ./update.sh;

> Just set `passthru.updateScript = nix-update-script { };` and everything magically works.

😲 
Just want to clarify, do I still need  `update.sh` in the same folder? If not then how does nix-update knows to pull `short_hash` in the new version?

A little bit of background info.

The reason for using  `passthru.updateScript` is to solve the automate update process does not update `short_hash`. https://github.com/NixOS/nixpkgs/pull/248291
