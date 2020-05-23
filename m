From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Sat, 23 May 2020 08:05:02 +0000
Message-ID: <88613.rc429525465@nixpkgs.nixlore.dev>
In-Reply-To: <88613.rc429524071@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.rc429524071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429525465
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -1,25 +1,54 @@
> [...]
>  
> -  patches = [ ./virtualenv-change-prefix.patch ];
> +  propagatedBuildInputs = [
> +    appdirs
> +    distlib
> +    filelock
> +    six
> +  ] ++ lib.optionals (pythonOlder "3.3") [

changed to isPy27 for "3.3" and "3.4" in https://github.com/NixOS/nixpkgs/pull/88613/commits/118667420dc3a3677a176fe00f3586e4f7ffda28
