From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubebuilder: needs kubebuilder-tools
Date: Sat, 11 Apr 2026 13:26:32 +0000
Message-ID: <205741.c4229500439@nixpkgs.nixlore.dev>
In-Reply-To: <205741@nixpkgs.nixlore.dev>
References: <205741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205741#issuecomment-4229500439
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that helps anyone, I have had that in a `nix-shell` and never motivated myself about trying to contribute it and do not need it anymore:

```nix
      kubebuilder-tools =
        {
          stdenvNoCC,
          etcd,
          kubectl,
          kubernetes,
          runCommand,
        }:
        let
          kubeApiServer =
            if stdenvNoCC.isDarwin then
              kubernetes.overrideAttrs (prev: {
                env = prev.env // {
                  WHAT = "cmd/kube-apiserver";
                };
                outputs = [ "out" ];
                installPhase = ''
                  runHook preInstall
                  for p in $WHAT; do
                    install -D _output/local/go/bin/''${p##*/} -t $out/bin
                  done
                  runHook postInstall
                '';
                meta.platforms = lib.platforms.darwin;
              })
            else
              kubernetes;

          pname = "kubebuilder-tools";
          inherit (kubeApiServer) version;
        in
        runCommand "${pname}-${version}"
          {
            inherit pname version;
            meta = {
              description = "Kubernetes control plane binaries for use with envtest library";
              homepage = "https://pkg.go.dev/sigs.k8s.io/controller-runtime/pkg/envtest";
              license = lib.licenses.asl20;
              platforms = lib.platforms.linux ++ lib.platforms.darwin;
            };
          }
          ''
            mkdir -p $out/bin
            ln -s ${etcd}/bin/etcd $out/bin/etcd;
            ln -s ${kubeApiServer}/bin/kube-apiserver $out/bin/kube-apiserver;
            ln -s ${kubectl}/bin/kubectl $out/bin/kubectl;
          '';
```

Then exported as an environment variable in `mkShell`:

```nix
          KUBEBUILDER_ASSETS = "${pkgs.callPackage kubebuilder-tools { }}/bin";
```
