From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize-sops: init at 2.4.0
Date: Sun, 21 Feb 2021 02:21:52 +0000
Message-ID: <113857.rc579737810@nixpkgs.nixlore.dev>
In-Reply-To: <113857.patch.83de5aa31a9b@nixpkgs.nixlore.dev>
References: <113857@nixpkgs.nixlore.dev> <113857.patch.83de5aa31a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113857#discussion_r579737810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/kustomize-sops.nix b/pkgs/development/tools/kustomize/kustomize-sops.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorSha256 = "0vn6vrczbdln7ngz061xixjwn899jn7p2a46770xqx44bh3f2lgv";
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/viaduct.ai/v1/ksops-exec/
> +    mv $out/bin/kustomize-sops $out/lib/viaduct.ai/v1/ksops-exec/ksops-exec
> +    rm -r $out/bin
> +  '';

```suggestion
  installPhase = ''
    mkdir -p $out/lib/viaduct.ai/v1/ksops-exec/
    mv $GOPATH/bin/kustomize-sops $out/lib/viaduct.ai/v1/ksops-exec/ksops-exec
  '';
```
