From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deck: add updateScript
Date: Sun, 13 Aug 2023 06:31:27 +0000
Message-ID: <248533.rc1292681502@nixpkgs.nixlore.dev>
In-Reply-To: <248533.patch.078cf44becff@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev> <248533.patch.078cf44becff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533#discussion_r1292681502
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -23,6 +23,8 @@ in buildGoModule rec {
>  
>    vendorHash = "sha256-jhLZvusYpX5fW1NCmJtwE/p9/wTwzA2hbwt657VsZts=";
>  
> +  passthru.updateScript = ./update.sh;

Try `nix-update-script`, also we don't really need the `short_hash` thing (it should match the tag?).
