From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Sat, 25 Sep 2021 18:28:07 +0000
Message-ID: <139333.rc716081768@nixpkgs.nixlore.dev>
In-Reply-To: <139333.patch.f8a6d105f72e@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.patch.f8a6d105f72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r716081768
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  imports = [
> +    (lib.mkRenamedOptionModule [ "documentation" "man" "manualPages" ] [ "documentation" "man" "man-db" "manualPages" ])
> +  ];
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.man-db ];

`cfg.package`
