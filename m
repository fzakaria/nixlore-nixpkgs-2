From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-git: init at 0.10.0
Date: Sat, 16 Oct 2021 22:18:49 +0000
Message-ID: <141762.rc730320495@nixpkgs.nixlore.dev>
In-Reply-To: <141762.rc730292106@nixpkgs.nixlore.dev>
References: <141762@nixpkgs.nixlore.dev> <141762.rc730292106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141762#discussion_r730320495
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -m644 -Dt $out/${pname} plugin.yaml
> +    cp helm-git helm-git-plugin.sh $out/${pname}/
> +
> +    patchShebangs $out/${pname}/helm-git{,-plugin.sh}
> +    wrapProgram $out/${pname}/helm-git \
> +        --prefix PATH : ${lib.makeBinPath [ coreutils findutils git gnugrep gnused ]}
> +
> +    runHook postInstall

Can you explain why you'd like to see this change?

I assume the reasoning for the "don't use ${pname} here, as the installPhase is somewhat very specific to the package anyways"?
