From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:26:10 +0000
Message-ID: <226218.rc1168605987@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168605987
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,11 +1,71 @@
> [...]
> +}
> +# Whether to enable the X window system
> +, withX11 ? true
> +# Most of the input methods and other build features are enabled by default,
> +# the following attribute set can be used to disable some of them. It's parsed
> +# when we set `configureFlags`. If you find other configure Flags that require
> +# dependencies, it'd be nice to make that contribution here.
> +, enabledFeatures ? {

Nit

```suggestion
, enableFeatures ? {
```
