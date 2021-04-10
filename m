From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octant: 0.18.0 -> 0.19.0
Date: Sat, 10 Apr 2021 14:45:05 +0000
Message-ID: <118994.rc611053332@nixpkgs.nixlore.dev>
In-Reply-To: <118994.patch.5ac1f4554163@nixpkgs.nixlore.dev>
References: <118994@nixpkgs.nixlore.dev> <118994.patch.5ac1f4554163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118994#discussion_r611053332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/octant/default.nix b/pkgs/applications/networking/cluster/octant/default.nix
> @@ -1,27 +1,28 @@
> [...]
> +      suffix = {
> +        x86_64-linux = "Linux-64bit";
> +        aarch64-linux = "Linux-arm64";
> +        x86_64-darwin = "macOS-64bit";
> +      }."${system}" or (throw "Unsupported system: ${system}");
> +      baseurl = "https://github.com/vmware-tanzu/octant/releases/download";
> +      fetchsrc = version: sha256: fetchzip {
> +          url = "${baseurl}/v${version}/octant_${version}_${suffix}.tar.gz";

```suggestion
      fetchsrc = version: sha256: fetchzip {
          url = "https://github.com/vmware-tanzu/octant/releases/download/v${version}/octant_${version}_${suffix}.tar.gz";
```
