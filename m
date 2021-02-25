From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Thu, 25 Feb 2021 05:41:50 +0000
Message-ID: <113177.rc582559529@nixpkgs.nixlore.dev>
In-Reply-To: <113177.rc576608849@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev> <113177.rc576608849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#discussion_r582559529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dirdiff/default.nix b/pkgs/tools/text/dirdiff/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  # If we don't create the directories ourselves, then 'make install' creates
> +  # files named 'bin' and 'lib'.
> +  preInstall = ''
> +    mkdir -p $out/bin $out/lib
> +  '';
> +  installFlags = [ "BINDIR=\${out}/bin" "LIBDIR=\${out}/lib" ];

I would prefer if you use placeholder. Greping nixpkgs is not a good metric because it also counts all the dust and rusted packages.
