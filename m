From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2/OVMF: add hooks for building for IA32 on 64bit stdenv
Date: Sat, 10 Apr 2021 14:36:26 +0000
Message-ID: <118991.rc611052250@nixpkgs.nixlore.dev>
In-Reply-To: <118991.patch.cf0f61d43c96@nixpkgs.nixlore.dev>
References: <118991@nixpkgs.nixlore.dev> <118991.patch.cf0f61d43c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118991#discussion_r611052250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -2,25 +2,47 @@
>  , csmSupport ? false, seabios ? null
>  , secureBoot ? false
>  , httpSupport ? false
> +, crossIa32 ? false
>  }:
>  
>  assert csmSupport -> seabios != null;
> +assert crossIa32 == false || (stdenv.isi686 || stdenv.isx86_64);

```suggestion
```
