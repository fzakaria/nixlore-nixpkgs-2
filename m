From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Fri, 14 May 2021 11:48:47 +0000
Message-ID: <121652.rc632473946@nixpkgs.nixlore.dev>
In-Reply-To: <121652.patch.1c516ffb3cae@nixpkgs.nixlore.dev>
References: <121652@nixpkgs.nixlore.dev> <121652.patch.1c516ffb3cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121652#discussion_r632473946
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -1,38 +1,75 @@
> [...]
> -    "-Dversion_override=${version}"
>      "-Dman-pages=true"
> +    "-Dversion_override=${version}"
> +    "-Dxwayland=${lib.boolToString withXwayland}"
>    ];
> 
> +  postPatch = ''
> +    sed -i -e 's|<drm_fourcc.h>|<libdrm/drm_fourcc.h>|' *.c

`substituteInPlace` is preferred btw because it prints a warning when the pattern doesn't match anymore.
