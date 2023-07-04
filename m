From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: add wrapper
Date: Tue, 04 Jul 2023 20:42:58 +0000
Message-ID: <240639.rc1252348212@nixpkgs.nixlore.dev>
In-Reply-To: <240639.rc1252336601@nixpkgs.nixlore.dev>
References: <240639@nixpkgs.nixlore.dev> <240639.rc1252336601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240639#discussion_r1252348212
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/wrapper.nix b/pkgs/tools/admin/lxd/wrapper.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    (writeShellScriptBin "apparmor_parser" ''
> +      exec '${apparmor-parser}/bin/apparmor_parser' -I '${apparmor-profiles}/etc/apparmor.d' "$@"
> +    '')
> +  ];
> +in
> +symlinkJoin {
> +  name = "lxd-${lxd-unwrapped.version}";

Added to existing inherit.
