From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Sun, 17 Jul 2022 13:15:13 +0000
Message-ID: <173681.rc922832257@nixpkgs.nixlore.dev>
In-Reply-To: <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r922832257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    substituteInPlace Makefile \
> +      --replace "/bin/bash" "${runtimeShell}"
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make HOME=$(mktemp -d)

Please set this in preBuild
