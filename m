From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpm: init at 0.35.1
Date: Sat, 16 Jul 2022 00:15:56 +0000
Message-ID: <181551.rc922586620@nixpkgs.nixlore.dev>
In-Reply-To: <181551.patch.dc968bc7c3a5@nixpkgs.nixlore.dev>
References: <181551@nixpkgs.nixlore.dev> <181551.patch.dc968bc7c3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181551#discussion_r922586620
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/share/cpm/
> +    cp ./cmake/CPM.cmake ${placeholder "out"}/share/cpm/

Remember to decorate custom phases, surrounding the code with `runHook pre<phase name>` and  `runHook post<phase name>`.
