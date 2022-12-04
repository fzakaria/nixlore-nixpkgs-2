From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Sun, 04 Dec 2022 10:29:59 +0000
Message-ID: <203932.rc1038945672@nixpkgs.nixlore.dev>
In-Reply-To: <203932.rc1038943837@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev> <203932.rc1038943837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#discussion_r1038945672
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27822,6 +27822,8 @@ with pkgs;
>  
>    calibre-web = callPackage ../servers/calibre-web { };
>  
> +  inherit (callPackage ../applications/networking/cluster/calico {}) calico-apiserver calico-app-policy calico-cni-plugin calico-kube-controllers calico-pod2daemon calico-typha calicoctl confd-calico;

Nix is not whitespace or indentation bound. You can do something like this:
```nix
  inherit (callPackage ../applications/networking/cluster/calico {})
    calico-apiserver
    calico-app-policy
    calico-cni-plugin
    calico-kube-controllers
    calico-pod2daemon
    calico-typha
    calicoctl
    confd-calico;
```
Or you can just split however you like while keeping columns 80 character wide. Nixpkgs doesn't have a well-defined coding standard yet... It just looks more readable like this IMO.
