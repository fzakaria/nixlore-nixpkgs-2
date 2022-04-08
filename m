From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Fri, 08 Apr 2022 08:02:01 +0000
Message-ID: <166909.rc845847026@nixpkgs.nixlore.dev>
In-Reply-To: <166909.rc842761064@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.rc842761064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r845847026
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    for mp in math.1 mcc.1 wolframscript.1; do
> +      ln -s $out/libexec/${dirName}/SystemFiles/SystemDocumentation/Unix/$mp $out/share/man/man1/$mp
> +    done
> +  '';
> +
> +  dontBuild = true;
> +
> +  # This is primarily an IO bound build; there's little benefit to building remotely.

The main issue is that the program can not be redistributed. For this reason the installer has to be downloaded and added to the store manually. The derivation then takes care of the installation. (Same as for Mathemetica.=

In any case, the installer is 1.4GB and the installation procedure mostly uncompress things and the installed derivation becomes 5.3GB.
