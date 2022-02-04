From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 23:11:48 +0000
Message-ID: <158089.rc799872803@nixpkgs.nixlore.dev>
In-Reply-To: <158089.rc799412266@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.rc799412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799872803
X-GitHub-Login: zowoq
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

Top level is usually preferred if it only needs to be set once and doesn't need any other changes for it to work.
