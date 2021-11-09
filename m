From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Tue, 09 Nov 2021 20:08:52 +0000
Message-ID: <145166.rc745977364@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r745977364
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -1,19 +1,41 @@
> [...]
> +    leaveDotGit = true;
>      sha256 = "0b554cngg2j3wnadpqwhq3dv3la8vvvzyww2diw4il4gl4j6xj0j";
>    };
>  
>    vendorSha256 = "0r26h4vp11wbl7nk3y7c22p60q7lspy8nr58khxyczdqjk6wrdjp";
>  
> -  subPackages = [ "app/kumactl" ];
> +  nativeBuildInputs = (if onlyCli then [] else [ coredns ]);

Please use `lib.optional` for this check
