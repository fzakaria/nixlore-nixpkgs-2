From: "morganava" <morganava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Wed, 14 Jul 2021 13:40:55 +0000
Message-ID: <128440.rc669625605@nixpkgs.nixlore.dev>
In-Reply-To: <128440.rc667534392@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.rc667534392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r669625605
X-GitHub-Login: morganava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    pushd $out/bin
> +    for file in ricochet-refresh tor; do
> +      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} --set-rpath ${rpath} $file
> +    done
> +    popd
> +
> +    # trigger running of copyDesktop Items
> +    runHook postInstall

I had to add the postInstall hook or else the generated desktop file would not be deployed. As it stands, I still need to logout/login for Ricochet to show up in the application list.
