From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtctl: init at 0.52.0
Date: Fri, 06 May 2022 16:50:17 +0000
Message-ID: <171734.rc867005850@nixpkgs.nixlore.dev>
In-Reply-To: <171734.rc867002652@nixpkgs.nixlore.dev>
References: <171734@nixpkgs.nixlore.dev> <171734.rc867002652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171734#discussion_r867005850
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1203,6 +1203,8 @@ with pkgs;
>  
>    ventoy-bin = callPackage ../tools/cd-dvd/ventoy-bin { };
>  
> +  virtctl = callPackage ../tools/virtualization/kubevirt/virtctl.nix { };

Should I change the package name to `kubevirt` then? This is only virtctl and there are other KubeVirt components, too. The other KubeVirt components never need to be installed on NixOS, as they only run in containers. But in theory these containers could one day be built with Nix (the package manager).
