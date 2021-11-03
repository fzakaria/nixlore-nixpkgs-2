From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo: add rtlcss depenency
Date: Wed, 03 Nov 2021 12:56:00 +0000
Message-ID: <144367.rc741908169@nixpkgs.nixlore.dev>
In-Reply-To: <144367.patch.4631d5e06e80@nixpkgs.nixlore.dev>
References: <144367@nixpkgs.nixlore.dev> <144367.patch.4631d5e06e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144367#discussion_r741908169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/odoo/default.nix b/pkgs/applications/finance/odoo/default.nix
> @@ -40,12 +33,13 @@ buildPythonApplication rec {
> [...]
> +    nodePackages.rtlcss
>    ];
>  
>    # needs some investigation
>    doCheck = false;
>  
> -  makeWrapperArgs = [ "--prefix" "PATH" ":" "${wkhtmltopdf}/bin" ];
> +  makeWrapperArgs = [ "--prefix" "PATH" ":" "${lib.makeBinPath [ wkhtmltopdf nodePackages.rtlcss ]}" ];

Great that you use makeBinPath here.
