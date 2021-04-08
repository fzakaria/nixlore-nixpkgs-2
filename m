From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blucontrol-wrapper: init
Date: Thu, 08 Apr 2021 12:21:42 +0000
Message-ID: <116651.rc609637228@nixpkgs.nixlore.dev>
In-Reply-To: <116651.rc607420883@nixpkgs.nixlore.dev>
References: <116651@nixpkgs.nixlore.dev> <116651.rc607420883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116651#discussion_r609637228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
> @@ -0,0 +1,32 @@
> [...]
> +    buildCommand = ''
> +      makeWrapper ${blucontrolEnv}/bin/blucontrol $out/bin/blucontrol \
> +        --prefix PATH : ${lib.makeBinPath [ blucontrolEnv ]}
> +    '';
> +
> +    # trivial derivation
> +    preferLocalBuild = true;
> +    allowSubstitues = false;

I am not sure why I wanted to remove this.

Tbh those options could probably be removed treewide from all packages and the real world difference would be ignorable.
