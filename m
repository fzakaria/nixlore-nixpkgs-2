From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Tue, 18 Jul 2023 17:12:18 +0000
Message-ID: <244152.rc1267084049@nixpkgs.nixlore.dev>
In-Reply-To: <244152.r1535534298@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.r1535534298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267084049
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      # expects a .app folder in the source folder
> +      mkdir $out/Applications
> +      cp -r ${appName}.app/ $appDir
> +    fi
> +
> +    # Make application available in bin/
> +    if [[ "${toString wrapBinary}" = "1" ]] ; then
> +      makeWrapper $binDir/${binaryName} $out/bin/${pname}

Do we have any idea why? Is this about the binary not having execute permissions or something?
