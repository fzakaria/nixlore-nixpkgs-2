From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-websocket: init at 4.9.0
Date: Sat, 10 Apr 2021 16:38:27 +0000
Message-ID: <119057.rc611065891@nixpkgs.nixlore.dev>
In-Reply-To: <119057@nixpkgs.nixlore.dev>
References: <119057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119057#discussion_r611065891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-websocket.nix b/pkgs/applications/video/obs-studio/obs-websocket.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postInstall = let
> +    pluginPath = {
> +      i686-linux = "bin/32bit";
> +      x86_64-linux = "bin/64bit";
> +    }.${stdenv.targetPlatform.system} or (throw "Unsupported system: ${stdenv.targetPlatform.system}");
> +  in ''
> +    mkdir -p $out/share/obs/obs-plugins/obs-websocket/${pluginPath}
> +    ln -s $out/lib/obs-plugins/obs-websocket.so $out/share/obs/obs-plugins/obs-websocket/${pluginPath}

Maybe move it if it is only required in the target directory.
