From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 20.10.6 -> 20.10.7
Date: Tue, 15 Jun 2021 10:59:50 +0000
Message-ID: <125946.rc651680104@nixpkgs.nixlore.dev>
In-Reply-To: <125946.patch.e2b28504ab04@nixpkgs.nixlore.dev>
References: <125946@nixpkgs.nixlore.dev> <125946.patch.e2b28504ab04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125946#discussion_r651680104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -142,6 +142,15 @@ rec {
>        sqlite lvm2 btrfs-progs systemd libseccomp
>      ] ++ optionals (buildxSupport) [ docker-buildx ];
>  
> +    postPatch = ''
> +      patchShebangs ./man
> +      patchShebangs ./scripts/build/

```suggestion
      patchShebangs man scripts/build/
```
