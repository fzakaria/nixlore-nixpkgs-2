From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 01:05:54 +0000
Message-ID: <100120.rc502992962@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc502990494@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc502990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502992962
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # use pythonEnv, so that patchShebang fixup will choose this interpreter
> +  pythonEnv = python3.withPackages(ps: with ps; [
> +    pygobject3
> +    dbus-python
> +  ]);
> +in
> +
> +stdenv.mkDerivation rec {

My initial derivation was indeed using `buildPythonApplication` but it included a lot more explicit settings and manual wrappers. Quite like your lollypop expression.
The current version is based on @jonringer's original which seems to avoid the need for this.

However I'm not entire familiar with how pythonEnv achieves this so I'm happy to adjust and follow whichever is more appropriate.
