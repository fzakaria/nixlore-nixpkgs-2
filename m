From: "karolinschlegel" <karolinschlegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo15: init at 15.0-20230720
Date: Sat, 26 Aug 2023 12:50:52 +0000
Message-ID: <251413.rc1306433746@nixpkgs.nixlore.dev>
In-Reply-To: <251413.rc1306381830@nixpkgs.nixlore.dev>
References: <251413@nixpkgs.nixlore.dev> <251413.rc1306381830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251413#discussion_r1306433746
X-GitHub-Login: karolinschlegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/odoo/odoo15.nix b/pkgs/applications/finance/odoo/odoo15.nix
> @@ -0,0 +1,128 @@
> [...]
> +  ];
> +
> +  # takes 5+ minutes and there are not files to strip
> +  dontStrip = true;
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests = { inherit (nixosTests) odoo; };

> edit: theres with pkgs at the top so odoo15 should just work

`tests = { inherit (nixosTests) odoo; };` does not work. It uses the default ` pkgs.odoo` package.
So I need something like
`tests = { inherit (nixosTests) odoo { package = pkgs.odoo15}; };` but I'm not sure how to achieve that.

> but you could also add odoo15 in the top of all-tests as it's just a file loaded by callPackage aswell

Probably that's the way to go?
