From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nim2: init 2.0.0
Date: Sat, 05 Aug 2023 09:48:33 +0000
Message-ID: <246800.rc1285010918@nixpkgs.nixlore.dev>
In-Reply-To: <246800.patch.ae8f2897f7ce@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev> <246800.patch.ae8f2897f7ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800#discussion_r1285010918
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/sdl2/default.nix b/pkgs/development/nim-packages/sdl2/default.nix
> @@ -1,16 +1,20 @@
> [...]
> -    inherit (finalAttrs) pname version;
> -    hash = "sha256-Vtcj8goI4zZPQs2TbFoBFlcR5UqDtOldaXSH/+/xULk=";
> +  version = "2.0.5";
> +  src = fetchFromGitHub {
> +    owner = "nim-lang";
> +    repo = "sdl2";
> +    rev = "v${final.version}";
> +    hash = "sha256-qDtVSnf+7rTq36WAxgsUZ8XoUk4sKwHyt8EJcY5WP+o=";

I'm getting:
```
error: hash mismatch in fixed-output derivation '/nix/store/1dsj4yrq3yb4cd0xhhavgjvba1y9jf4q-source.drv':
         specified: sha256-qDtVSnf+7rTq36WAxgsUZ8XoUk4sKwHyt8EJcY5WP+o=
            got:    sha256-oUTUWuBphoR0pBMkcJBVDW+dnnF8KK23F7eW3lOLNO4=
```
