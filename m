From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fakeredis: add patch to support redis<=4.1.0
Date: Wed, 26 Jan 2022 21:14:14 +0000
Message-ID: <156851.rc793052959@nixpkgs.nixlore.dev>
In-Reply-To: <156851.patch.5e9e68e5bbb6@nixpkgs.nixlore.dev>
References: <156851@nixpkgs.nixlore.dev> <156851.patch.5e9e68e5bbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156851#discussion_r793052959
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
> @@ -42,6 +45,15 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  patches = [
> +    # Support for redis >= 4.1.0, https://github.com/jamesls/fakeredis/pull/324
> +    (fetchpatch {
> +      name = "support-redis-4.1.0.patch";
> +      url = "https://github.com/jamesls/fakeredis/commit/8ef8dc6dacc9baf571d66a25ffbf0fadd7c70f78.patch";

I believe that this patch actually adds support for `redis<=4.1.0` not `redis>=4.1.0`. Would you mind updating the commit message?
