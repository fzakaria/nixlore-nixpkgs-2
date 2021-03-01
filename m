From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Mon, 01 Mar 2021 20:27:14 +0000
Message-ID: <114737.rc585026226@nixpkgs.nixlore.dev>
In-Reply-To: <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev> <114737.patch.7b5c38e97384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#discussion_r585026226
X-GitHub-Login: zowoq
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

Looks like this line can be dropped and the `mk-docker-opts.sh` file can be removed from the repo?
