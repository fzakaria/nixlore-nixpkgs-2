From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Sat, 19 Jun 2021 23:13:09 +0000
Message-ID: <127490.rc654851197@nixpkgs.nixlore.dev>
In-Reply-To: <127490.patch.36f6ee3debea@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.patch.36f6ee3debea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r654851197
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dontBuild = true;
> +  doCheck = false;
> +
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/bin
> +    cp hash-id.py ${placeholder "out"}/bin/hash-identifier
> +    chmod +x ${placeholder "out"}/bin/hash-identifier
> +  '';

`buildPythonPackage` is usually for exporting python modules which can be imported. If this is a just a python script. you could probably just run `patchShebangs` on it, and call it good.
