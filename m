From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_firefox:_sha{256,_512}_=E2=86=92_hash?=
Date: Fri, 27 Oct 2023 19:24:11 +0000
Message-ID: <255518.rc1374967290@nixpkgs.nixlore.dev>
In-Reply-To: <255518.patch.360adf5509f1@nixpkgs.nixlore.dev>
References: <255518@nixpkgs.nixlore.dev> <255518.patch.360adf5509f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255518#discussion_r1374967290
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
> @@ -43,6 +43,7 @@ writeScript "update-${attrPath}" ''
>    gpgv --keyring="$GNUPGHOME"/pubring.kbx "$HOME"/shasums.asc "$HOME"/shasums
>  
>    hash=$(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o)
> +  sriHash=$(nix-hash --type sha512 --to-sri "$hash")

sriHash is not used, maybe you forgot to update the update-source-version expr
