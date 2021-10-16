From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-git: init at 0.10.0
Date: Sat, 16 Oct 2021 17:44:00 +0000
Message-ID: <141762.rc730292106@nixpkgs.nixlore.dev>
In-Reply-To: <141762.patch.20c78da41fd1@nixpkgs.nixlore.dev>
References: <141762@nixpkgs.nixlore.dev> <141762.patch.20c78da41fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141762#discussion_r730292106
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

```suggestion
    install -dm755 $out/helm-git
    install -m644 -Dt $out/helm-git plugin.yaml
    cp helm-git helm-git-plugin.sh $out/helm-git/

    patchShebangs $out/helm-git/helm-git{,-plugin.sh}
    wrapProgram $out/helm-git/helm-git \
        --prefix PATH : ${lib.makeBinPath [ coreutils findutils git gnugrep gnused ]}

    runHook postInstall
```
