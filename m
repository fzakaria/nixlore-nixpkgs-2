From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 00:49:27 +0000
Message-ID: <100120.rc502990494@nixpkgs.nixlore.dev>
In-Reply-To: <100120.r506237437@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.r506237437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502990494
X-GitHub-Login: worldofpeace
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

please switch to using buildPythonApplication, see my expression for lollypop https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/lollypop/default.nix#L25
