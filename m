From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/misc: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 17:18:38 +0000
Message-ID: <138536.rc711775538@nixpkgs.nixlore.dev>
In-Reply-To: <138536.rc711775116@nixpkgs.nixlore.dev>
References: <138536@nixpkgs.nixlore.dev> <138536.rc711775116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138536#discussion_r711775538
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xboxdrv/default.nix b/pkgs/misc/drivers/xboxdrv/default.nix
> @@ -1,15 +1,27 @@
> [...]
>    inherit version;
>  
> -  src = fetchurl {
> -    url = "https://github.com/xboxdrv/xboxdrv/archive/v${version}.tar.gz";
> -    sha256 = "0jx2wqmc7602dxyj19n3h8x0cpy929h7c0h39vcc5rf0q74fh3id";
> +  src = fetchFromGitHub {
> +    owner = "xboxdrv";
> +    repo = "xboxdrv";

i am not going to add this suggestion.
variables should only used if the values change often/are unpredictable.
if they are static leave them static. otherwise debugging is more cumbersome.
