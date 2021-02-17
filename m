From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Wed, 17 Feb 2021 20:25:44 +0000
Message-ID: <106901.rc577919966@nixpkgs.nixlore.dev>
In-Reply-To: <106901.rc577918572@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.rc577918572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r577919966
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      GLOBIGNORE="$out/${pname}"
> +      mv $out/* -t $out/${pname}
> +    '';
> +  };
> +
> +  helm-diff = buildHelmPlugin {
> +    name = "helm-diff";
> +    url = "https://github.com/databus23/helm-diff/releases/download/v3.1.3/helm-diff-linux.tgz";

I've been using this:
```nix
buildGoModule {
  # ...
  nativeBuildInputs = [
    yq
  ];
  postPatch = ''
    ${yq}/bin/yq -Y -i -S 'del(.hooks)' plugin.yaml
  '';
  postInstall = ''
    install -dm755 $out/plugin
    mv $out/bin $out/plugin/
    mv $out/plugin/bin/{helm-,}diff
    install -m644 -Dt $out/plugin LICENSE plugin.yaml
  '';
  # ...
}
