From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Wed, 10 Nov 2021 12:12:30 +0000
Message-ID: <145166.rc746528922@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r746528922
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26143,7 +26143,11 @@ with pkgs;
>    linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
>    linkerd_stable = linkerd;
>  
> -  kumactl = callPackage ../applications/networking/cluster/kumactl { };
> +  kuma = callPackage ../applications/networking/cluster/kuma { };
> +  kumactl = callPackage ../applications/networking/cluster/kuma {
> +    isFull = false; pname = "kumactl"; };
> +  kuma_experimental = callPackage ../applications/networking/cluster/kuma {

Same as before, and put each item on a separate line
