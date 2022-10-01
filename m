From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Sat, 01 Oct 2022 20:41:48 +0000
Message-ID: <178442.rc985142680@nixpkgs.nixlore.dev>
In-Reply-To: <178442.rc967853769@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.rc967853769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r985142680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +    buildFlagsArray+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
> +  '';
> +
> +  installFlags = [
> +    "prefix=${placeholder "out"}"
> +  ];
> +
> +  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;

> If that's the new recommended way of doing it then the manual should get updated.

Depends a bit on the usecase. It does not always work but eg when generating man pages it should be used and we should probably update the docs to consider this.
