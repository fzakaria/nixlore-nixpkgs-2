From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 16:35:28 +0000
Message-ID: <204713.rc1047413925@nixpkgs.nixlore.dev>
In-Reply-To: <204713.patch.6cb4b4495e2d@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.patch.6cb4b4495e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1047413925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
> @@ -38,6 +38,17 @@ stdenv.mkDerivation rec {
>          *.rules
>    '';
>  
> +  postInstall = ''
> +    install -D -m 755 misc/mdcheck ''${out}/bin/mdcheck

```suggestion
    install -D -m 755 misc/mdcheck $out/bin/mdcheck
```
