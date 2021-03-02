From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Tue, 02 Mar 2021 10:26:11 +0000
Message-ID: <114737.rc585443783@nixpkgs.nixlore.dev>
In-Reply-To: <114737.rc585026226@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.rc585026226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r585443783
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -53,21 +55,28 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    chmod +x $out/bin/kube-addons
>      patchShebangs $out/bin/kube-addons
>      wrapProgram $out/bin/kube-addons --set "KUBECTL_BIN" "$out/bin/kubectl"
>  
> +    cp cluster/addons/addon-manager/kube-addons.sh $out/bin/kube-addons-lib.sh
> +
>      cp ${./mk-docker-opts.sh} $out/bin/mk-docker-opts.sh

Done (481d5dc1783abe86e857d95d70658ff94805d27f)
