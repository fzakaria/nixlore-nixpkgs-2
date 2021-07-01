From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Thu, 01 Jul 2021 23:07:40 +0000
Message-ID: <128889.rc662640224@nixpkgs.nixlore.dev>
In-Reply-To: <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r662640224
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rui314";
> +    repo = "mold";
> +    rev = "v${version}";
> +    sha256 = "sha256-yIkW6OCXhlHZ1jC8/yMAdJbSgY9K40POT2zWv6wYr5E=";
> +  };
> +  nativeBuildInputs = [ clang_12 cmake lld_12 tbb xxHash zlib openssl git ];
> +  dontUseCmakeConfigure = "true";

This line looks weird like this.
```suggestion
  dontUseCmakeConfigure = true;
```
