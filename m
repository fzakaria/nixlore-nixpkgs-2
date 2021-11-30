From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Tue, 30 Nov 2021 18:51:34 +0000
Message-ID: <147714.rc759569487@nixpkgs.nixlore.dev>
In-Reply-To: <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev> <147714.patch.368b22d09b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#discussion_r759569487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
> @@ -91,6 +91,7 @@ in stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      rm -r powerdnsadmin/static powerdnsadmin/assets.py
> +    sed -i "s/id:/'id':/" migrations/versions/787bdba9e147_init_db.py

Why is this required?
