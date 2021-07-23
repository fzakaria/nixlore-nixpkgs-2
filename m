From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Fri, 23 Jul 2021 13:28:00 +0000
Message-ID: <121937.rc675564158@nixpkgs.nixlore.dev>
In-Reply-To: <121937.rc654944167@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.rc654944167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r675564158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    bash ./sample_head.sh -v --file README.md
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mv optparse.bash $out/bin/

If you use it in a nix package then you can substitute the store path with ``${optparse}/libexec/optparse.bash``.
