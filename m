From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 11 Sep 2022 07:59:06 +0000
Message-ID: <189091.rc967780091@nixpkgs.nixlore.dev>
In-Reply-To: <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r967780091
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +    hash = "sha256-VFJcPemwlucwUOCW4CNit6EB2CAmX1kYQeziAYP03os=";
> +  };
> +
> +  yarnNix = stdenv.mkDerivation {
> +    pname = "gnome-shell-extension-pano-yarn-nix";
> +    name = "gnome-shell-extension-pano-yarn-nix-${version}";
> +    version = "${version}";
> +    src = panoSource;

This is working as expected when I build with `nix-build  -A gnomeExtensions.pano`.
However, `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` produces:

    $ nix-env --option system x86_64-linux -f /home/michojel/.cache/nixpkgs-review/rev-f1da58b2d3f927fefd2d369692ebdc58fa9aee1f/nixpkgs -qaP --xml --out-path --show-trace --meta  
    error: path '/nix/store/l6c2m0ccyn2c45ryzpids07k4sjk9rdr-gnome-shell-extension-pano-yarn-nix-v6.drv' is not valid                                                              
                                                                                                                                                                               
           … while realising the context of path '/nix/store/cpq1jbx2p8s842aq4blwrnxx3jjs28p8-gnome-shell-extension-pano-yarn-nix-v6/yarn.nix'
           
Does anybody have a clue? Is there some better way to build `yarn.nix` on the fly without manually copying `package.json` and `yarn.lock` files from the source?
