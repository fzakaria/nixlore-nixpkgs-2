From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Sat, 05 Jun 2021 23:22:47 +0000
Message-ID: <125242.rc646047824@nixpkgs.nixlore.dev>
In-Reply-To: <125242.patch.08ae5f5caf18@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.patch.08ae5f5caf18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r646047824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    wrapProgram $out/bin/kubebuilder --set PATH ${lib.makeBinPath [ go ]}
> +    runHook postInstall
> +  '';

```suggestion
  postInstall = ''
    wrapProgram $out/bin/kubebuilder \
      --prefix PATH : ${lib.makeBinPath [ go ]}
  '';
```
