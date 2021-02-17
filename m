From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Wed, 17 Feb 2021 20:26:54 +0000
Message-ID: <106901.rc577920627@nixpkgs.nixlore.dev>
In-Reply-To: <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r577920627
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  helm-diff = buildHelmPlugin {
> +    name = "helm-diff";
> +    url = "https://github.com/databus23/helm-diff/releases/download/v3.1.3/helm-diff-linux.tgz";
> +    sha256 = "sha256-oGmBPcCyUgq2YD4+CkGrbf6/JhzXJjmkaiqX/3a03aE=";
> +  };
> +
> +  helm-secrets = buildHelmPlugin {

```nix
stdenv.mkDerivation {
  # ...
  nativeBuildInputs = [
    makeWrapper
    yq
  ];
  buildInputs = [
    getopt
    sops
  ];
  dontBuild = true;
  postPatch = ''
    ${yq}/bin/yq -Y -i -S 'del(.hooks)' plugin.yaml
  '';
  installPhase = ''
    install -dm755 $out/plugin $out/plugin/scripts
    install -m644 -Dt $out/plugin LICENSE plugin.yaml
    cp -r scripts/* $out/plugin/scripts
    wrapProgram $out/plugin/scripts/run.sh \
        --prefix PATH : ${lib.makeBinPath [ getopt sops ] }
  '';
  # ...
}
```
