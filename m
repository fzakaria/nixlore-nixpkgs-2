From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maddy: 0.5.4 -> 0.6.2
Date: Sat, 25 Jun 2022 15:41:44 +0000
Message-ID: <178852.rc906696913@nixpkgs.nixlore.dev>
In-Reply-To: <178852.rc906696679@nixpkgs.nixlore.dev>
References: <178852@nixpkgs.nixlore.dev> <178852.rc906696679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178852#discussion_r906696913
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/maddy/default.nix b/pkgs/servers/maddy/default.nix
> @@ -1,21 +1,30 @@
> [...]
>    };
>  
> -  vendorSha256 = "sha256-rcHboPfs2mWg3sgsLmN1IPoppmuDcsx0bQICp6EzYsQ=";
> +
> +  patches = [
> +    # fixes user account creation: https://github.com/foxcpp/maddy/pull/507
> +    (fetchurl {
> +      url = "https://github.com/NickCao/maddy/commit/15163e75202dc2287733e75f1fc9c7e235d53184.patch";

Or wait a little more to see if @foxcpp would like to cut a 0.6.2 release? The 0.6.x things was a bit messy.
