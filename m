From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Wed, 14 Jun 2023 12:38:50 +0000
Message-ID: <197545.rc1229548117@nixpkgs.nixlore.dev>
In-Reply-To: <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1229548117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -31,6 +47,26 @@ buildPythonPackage rec {
> [...]
> +        gdk-pixbuf
> +        atk
> +      ])}"
> +    "--set GIO_MODULE_DIR ${lib.makeSearchPathOutput "out"
> +      "lib/gio/modules" ([
> +        glib-networking
> +      ])}"
> +  ];

When moving gobject to nativeBuildInputs this should be done automatically
