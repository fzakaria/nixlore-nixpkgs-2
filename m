From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 06 Jun 2021 16:18:38 +0000
Message-ID: <123287.rc646154688@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643102642@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643102642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r646154688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # Copy appl's source
> +    cp -r ./pipeworld/* $out/share/${pname}/
> +
> +    # Add command
> +    echo "#!${runtimeShell}
> +
> +    exec arcan $out/share/${pname}" > $out/bin/${pname}
> +    chmod +x $out/bin/${pname}

I am not sure if exec forwards the arguments.
