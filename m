From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [DRAFT] onlyoffice-documentserver-bin: init at 7.0.1
Date: Tue, 21 Sep 2021 18:26:20 +0000
Message-ID: <138818.rc713310182@nixpkgs.nixlore.dev>
In-Reply-To: <138818.r760113037@nixpkgs.nixlore.dev>
References: <138818@nixpkgs.nixlore.dev> <138818.r760113037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138818#discussion_r713310182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver-bin/default.nix b/pkgs/servers/onlyoffice-documentserver-bin/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    mv var/www/onlyoffice/documentserver/* $out/

Lets not pollute / with random web server files.
