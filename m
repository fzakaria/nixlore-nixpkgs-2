From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 4.4.8 -> 5.0.0
Date: Wed, 06 Oct 2021 07:40:53 +0000
Message-ID: <140707.rc722967726@nixpkgs.nixlore.dev>
In-Reply-To: <140707.patch.2961446fec86@nixpkgs.nixlore.dev>
References: <140707@nixpkgs.nixlore.dev> <140707.patch.2961446fec86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140707#discussion_r722967726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -34,7 +34,8 @@ buildGoModule rec {
>    installCheckPhase = ''
>      runHook preInstallCheck
>      $out/bin/k3d --help
> -    $out/bin/k3d version | grep "k3d version v${version}"
> +    $out/bin/k3d --version | grep "k3d version v${version}"
> +    $out/bin/k3d --version | grep "k3s version v${k3sVersion}"

```suggestion
    $out/bin/k3d --version | grep -e "k3d version v${version}" -e "k3s version v${k3sVersion}"
```
