From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pngout:_20150319_=E2=86=92_20200115?=
Date: Sun, 07 Nov 2021 20:01:42 +0000
Message-ID: <144958.rc744308654@nixpkgs.nixlore.dev>
In-Reply-To: <144958.rc744287477@nixpkgs.nixlore.dev>
References: <144958@nixpkgs.nixlore.dev> <144958.rc744287477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144958#discussion_r744308654
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngout/default.nix b/pkgs/tools/graphics/pngout/default.nix
> @@ -1,34 +1,49 @@
> [...]
> +    aarch64-linux = { folder = "aarch64"; ld-linux = "ld-linux-aarch64.so.1"; };
> +    armv7l-linux = { folder = "armv7"; ld-linux = "ld-linux-armhf.so.3"; };
> +    i686-linux = { folder = "i686"; ld-linux = "ld-linux.so.2"; };
> +    x86_64-darwin = { folder = "."; };
> +    x86_64-linux = { folder = "amd64"; ld-linux = "ld-linux-x86-64.so.2"; };
> +  };
> +  platform = platforms."${stdenv.hostPlatform.system}"
> +    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

Looks like the PR’s already been merged, but `platforms` is also used later in the definition of `meta.platforms`.
