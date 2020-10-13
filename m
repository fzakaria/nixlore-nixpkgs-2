From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: add missing dependencies, fix bin paths
Date: Tue, 13 Oct 2020 16:05:17 +0000
Message-ID: <99667.rc504075414@nixpkgs.nixlore.dev>
In-Reply-To: <99667.patch.35e0d351136e@nixpkgs.nixlore.dev>
References: <99667@nixpkgs.nixlore.dev> <99667.patch.35e0d351136e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99667#discussion_r504075414
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -12,17 +12,25 @@ python3Packages.buildPythonApplication rec {
> [...]
>      dbus-python docopt ewmh pygobject3 pyxdg
> -    setproctitle 
> +    setproctitle
>    ];
>  
>    doCheck = false; # There are no tests.
>  
> +  patchPhase = ''

Overriding patch phase will break the `patches` attribute.
```suggestion
  postPatch = ''
```
