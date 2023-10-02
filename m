From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: rip out dbfile overrides
Date: Mon, 02 Oct 2023 22:01:02 +0000
Message-ID: <258575.rc1343207304@nixpkgs.nixlore.dev>
In-Reply-To: <258575.rc1343206328@nixpkgs.nixlore.dev>
References: <258575@nixpkgs.nixlore.dev> <258575.rc1343206328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258575#discussion_r1343207304
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -230,9 +230,9 @@ in
>          plocate = (mkIf isPLocate (mkMerge [ common plocate ]));
>        };
>  
> -    environment.systemPackages = [ (cfg.locate.override { dbfile = cfg.output; }) ];

I've checked the source code for both mlocate and plocate, and both respect `LOCATE_PATH` now, so it should work correctly in all cases without the override.
