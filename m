From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.3 -> 6.4.2
Date: Tue, 17 Nov 2020 19:27:04 +0000
Message-ID: <97129.rc525429092@nixpkgs.nixlore.dev>
In-Reply-To: <97129.patch.9fb57ebd5064@nixpkgs.nixlore.dev>
References: <97129@nixpkgs.nixlore.dev> <97129.patch.9fb57ebd5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97129#discussion_r525429092
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -52,6 +52,7 @@ let
>        cp "${sweethome3dItem}/share/applications/"* $out/share/applications
>  
>        makeWrapper ${jre}/bin/java $out/bin/$exec \
> +        --set MESA_GL_VERSION_OVERRIDE 2.1 \

Please add a comment that explains why this is necessary / what goes wrong when you leave it out. That way whoever stumbles on this in the future will know when it is okay to remove it.
