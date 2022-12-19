From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: init at 0.1.0
Date: Mon, 19 Dec 2022 01:36:37 +0000
Message-ID: <206786.rc1051723246@nixpkgs.nixlore.dev>
In-Reply-To: <206786.rc1051705374@nixpkgs.nixlore.dev>
References: <206786@nixpkgs.nixlore.dev> <206786.rc1051705374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206786#discussion_r1051723246
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-LRzXuZQt5h3exw43UXUwLVIhveYVFw/SQ2YtHI9ZnWc=";
> +  };
> +
> +  buildInputs = [ python3 ];
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  configurePhase = false;
> +  buildPhase = false;

I just re-tested without either of these sets of options, without them I just see extra logs in the build that say:
```
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
```
Just to clarify, is your preference to remove these 2 lines since it doesn't impact the build?
