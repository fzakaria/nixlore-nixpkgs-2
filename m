From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.7.0
Date: Wed, 02 Nov 2022 08:38:17 +0000
Message-ID: <187403.rc1011370048@nixpkgs.nixlore.dev>
In-Reply-To: <187403.rc1002463949@nixpkgs.nixlore.dev>
References: <187403@nixpkgs.nixlore.dev> <187403.rc1002463949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187403#discussion_r1011370048
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-df7fK3aYoMP4x0XWscYb9xrHl0tl8L9GcgCDQ6lTTnc=";
> +  };
> +
> +  buildInputs = [ zig ];
> +
> +  buildPhase = ''
> +    export HOME="$(mktemp -d)"
> +    zig build -Drelease-fast=true

I think it should have been `zig build -Drelease-fast -Dcpu=baseline`.  Release fast disables runtime safety checks for extra performance which seems to be a selling point of this tool.
