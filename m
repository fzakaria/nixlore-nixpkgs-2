From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 03:57:34 +0000
Message-ID: <212039.rc1083387008@nixpkgs.nixlore.dev>
In-Reply-To: <212039@nixpkgs.nixlore.dev>
References: <212039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039#discussion_r1083387008
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36819,7 +36819,7 @@ with pkgs;
>      wxGTK = wxGTK32;
>    };
>  
> -  megam = callPackage ../applications/science/misc/megam { };
> +  inherit (ocamlPackages) megam;

Maybe do a tree-wide change so all package that use ocaml have the same pattern ? I did it so it is easier to test lots of version all at once.
