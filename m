From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Sat, 02 Oct 2021 13:34:53 +0000
Message-ID: <139333.rc720680542@nixpkgs.nixlore.dev>
In-Reply-To: <139333.rc716081768@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.rc716081768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r720680542
X-GitHub-Login: sternenseemann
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

Done, forgot that!
