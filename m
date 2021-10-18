From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-git: init at 0.10.0
Date: Mon, 18 Oct 2021 13:43:03 +0000
Message-ID: <141762.rc730935649@nixpkgs.nixlore.dev>
In-Reply-To: <141762.rc730292106@nixpkgs.nixlore.dev>
References: <141762@nixpkgs.nixlore.dev> <141762.rc730292106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141762#discussion_r730935649
X-GitHub-Login: SuperSandro2000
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

Using pname everywhere is an anti pattern and makes it harder to understand the code.
