From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 12:11:38 +0000
Message-ID: <158089.rc799412266@nixpkgs.nixlore.dev>
In-Reply-To: <158089.patch.7a7335d43e3e@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.patch.7a7335d43e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799412266
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26829,7 +26829,9 @@ with pkgs;
>  
>    jwm-settings-manager = callPackage ../applications/window-managers/jwm/jwm-settings-manager.nix { };
>  
> -  k3s = callPackage ../applications/networking/cluster/k3s {};
> +  k3s = callPackage ../applications/networking/cluster/k3s {
> +    buildGoModule = buildGo117Module;
> +  };

```suggestion
  k3s = callPackage ../applications/networking/cluster/k3s { };
```
buildGo117Module can be referenced directly at `k3s/default.nix`. No need to change top level.
