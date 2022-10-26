From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: add patches for CVE-2022-39269 & CVE-2022-39244
Date: Wed, 26 Oct 2022 23:03:35 +0000
Message-ID: <197782.rc1006258982@nixpkgs.nixlore.dev>
In-Reply-To: <197782.patch.f6369651e563@nixpkgs.nixlore.dev>
References: <197782@nixpkgs.nixlore.dev> <197782.patch.f6369651e563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197782#discussion_r1006258982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
> @@ -71,10 +71,14 @@ rec {
>          sha256 = "sha256-ENRfQh/HCXqInTV0tu8tGQO7+vTbST6XXpptERXMACE=";
>        };
>  
> -      patches = old.patches ++ (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches));
> +      patches = (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches));

```suggestion
      patches = map (x: patch-src + x) (readLinesToList ./config/pjsip_patches);
```
