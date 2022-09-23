From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Fri, 23 Sep 2022 19:59:02 +0000
Message-ID: <192086.rc979024801@nixpkgs.nixlore.dev>
In-Reply-To: <192086.patch.bb55ae0036f5@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev> <192086.patch.bb55ae0036f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#discussion_r979024801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -142,23 +142,20 @@ stdenv.mkDerivation rec {
> [...]
>        --prefix PYTHONPATH : "$program_PYTHONPATH" \
>        --add-flags '--python-use-system-env'
>    '';
>  
> -  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
> -  # found. See the explanation in libglvnd.
> +  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib
> +  # can be found. See the explanation in libglvnd.

Also it is a good idea to keep unrelated changes to a minimum when doing treewide changes to reduce the risk of merge conflicts and to keep the size of the commit to a minimum. Both the quoting changes in the files and reflowing is very unrelated to the treewide changes done here.
