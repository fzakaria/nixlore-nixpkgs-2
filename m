From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Tue, 18 Apr 2023 10:47:23 +0000
Message-ID: <226218.rc1169849250@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1169849250
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,85 @@
> [...]
> +  mlcc = true;
> +  mlterm-menu = true;
> +  mlimgloader = true;
> +  registobmp = true;
> +  mlfc = true;
> +}
> +# Whether to enable the X window system
> +, withX11 ? stdenv.isLinux

Perhaps

```suggestion
, enableX11 ? stdenv.isLinux
```

since all the other flags are called 'enable' too.

We really ought to set a standard on this..
