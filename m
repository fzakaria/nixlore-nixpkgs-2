From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Sun, 22 Jan 2023 11:20:06 +0000
Message-ID: <197545.rc1083434017@nixpkgs.nixlore.dev>
In-Reply-To: <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1083434017
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -31,6 +47,26 @@ buildPythonPackage rec {
> [...]
> +    "--set GIO_MODULE_DIR ${lib.makeSearchPathOutput "out"
> +      "lib/gio/modules" ([
> +        glib-networking
> +      ])}"
> +  ];
> +
>    preFixup = ''
>      wrapProgram $out/bin/gtimelog \

The proper way is to add `wrapGappsHook` to `nativeBuildInputs`. Ideally with this in `preFixup` to avoid double wrapping: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
