From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: add darwin as supported platform
Date: Mon, 22 Mar 2021 21:39:51 +0000
Message-ID: <117278.rc599093482@nixpkgs.nixlore.dev>
In-Reply-To: <117278.patch.c444a4a3ed29@nixpkgs.nixlore.dev>
References: <117278@nixpkgs.nixlore.dev> <117278.patch.c444a4a3ed29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117278#discussion_r599093482
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/velero/default.nix b/pkgs/applications/networking/cluster/velero/default.nix
> @@ -40,6 +40,6 @@ buildGoModule rec {
>        "https://github.com/vmware-tanzu/velero/releases/tag/v${version}";
>      license = licenses.asl20;
>      maintainers = [ maintainers.mbode maintainers.bryanasdev000 ];
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
