From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: support cross compilation by only conditionally running tests
Date: Fri, 17 Mar 2023 02:55:20 +0000
Message-ID: <221310.rc1139616711@nixpkgs.nixlore.dev>
In-Reply-To: <221310.patch.be1280ceea8d@nixpkgs.nixlore.dev>
References: <221310@nixpkgs.nixlore.dev> <221310.patch.be1280ceea8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221310#discussion_r1139616711
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
> @@ -14,7 +21,7 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-CjuH4ANP2bJDeA+o+1j+obbtk5/NVLet/OFS3Rms4r0=";
>  
> -  doCheck = false;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

~~This is the default, just set `doCheck = true`, and stdenv would take care of it.~~
Edit: I was wrong, the hack in stdenv is a thing of the past and is no longer recommended to be relied upon.
