From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 15:33:01 +0000
Message-ID: <100120.rc503375370@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r503375370
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,95 @@
> [...]
> +    wrapPythonProgramsIn $out/lib "$out $propagatedBuildInputs"
> +
> +    # NOTE The following may not be necessary in version 0.9.0+
> +    # Remove unused pkla file
> +    rm ${placeholder "out"}/var/lib/polkit-1/localauthority/10-vendor.d/org.rnd2.cpupower-gui.pkla
> +    # And empty directories
> +    rmdir -p --ignore-fail-on-non-empty ${placeholder "out"}/var/lib/polkit-1/localauthority/10-vendor.d
> +  '';

throughout here you used `placeholder out` in the phases, and this really isn't needed in the phases and you can safely use `$out` in the particular expression
