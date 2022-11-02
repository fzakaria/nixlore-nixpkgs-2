From: "natecraddock" <natecraddock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.7.0
Date: Wed, 02 Nov 2022 14:18:50 +0000
Message-ID: <187403.rc1011835969@nixpkgs.nixlore.dev>
In-Reply-To: <187403.rc1002463949@nixpkgs.nixlore.dev>
References: <187403@nixpkgs.nixlore.dev> <187403.rc1002463949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187403#discussion_r1011835969
X-GitHub-Login: natecraddock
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

@McSinyx is correct. Zig release modes are mutually exclusive.

I recommend `-Drelease-fast` because it will crash on most errors either way, but in a fast release the fuzzy finder is much more useful. (I'm the creator of zf, and I use it daily and haven't seen a crash in months anyway)
