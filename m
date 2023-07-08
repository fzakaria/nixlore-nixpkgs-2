From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atop: Fix regression in enabling atop units
Date: Sat, 08 Jul 2023 13:24:39 +0000
Message-ID: <240774.rc1257267240@nixpkgs.nixlore.dev>
In-Reply-To: <240774.rc1256421679@nixpkgs.nixlore.dev>
References: <240774@nixpkgs.nixlore.dev> <240774.rc1256421679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240774#discussion_r1257267240
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
> @@ -136,36 +136,37 @@ in
>            packages = [ atop (lib.mkIf cfg.netatop.enable cfg.netatop.package) ];
>            services =
>              mkService cfg.atopService.enable "atop" [ atop ]

The return value from mkService is wrapped by lib.mkIf, so I don't think it can be updated without modification. Based on your suggestion, though, I pulled the lib.mkIf code out of mkService and replicated at each site where mkService is called and then restructured to use lib.mkMerge. Does that look better?
