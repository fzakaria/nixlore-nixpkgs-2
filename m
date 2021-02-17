From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Wed, 17 Feb 2021 20:22:51 +0000
Message-ID: <106901.rc577918312@nixpkgs.nixlore.dev>
In-Reply-To: <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.patch.d87a39df1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r577918312
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +in {
> +
> +  helm-s3 = let
> +    pname = "helm-s3";
> +    version = "0.10.0";
> +  in buildHelmPlugin rec {
> +    name = "${pname}-${version}";
> +    url = "https://github.com/hypnoglow/helm-s3/releases/download/v${version}/helm-s3_${version}_linux_amd64.tar.gz";

we'll need to parameterize this to support darwin
