From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] pjsip: add patches for CVE-2022-39269 & CVE-2022-39244
Date: Sat, 29 Oct 2022 02:09:41 +0000
Message-ID: <198154.rc1008608977@nixpkgs.nixlore.dev>
In-Reply-To: <198154.rc1007555163@nixpkgs.nixlore.dev>
References: <198154@nixpkgs.nixlore.dev> <198154.rc1007555163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198154#discussion_r1008608977
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -67,7 +67,11 @@ let
> [...]
>        src = fetchFromGitHub src-args;
>  
> -      patches = old.patches ++ (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches));
> +      patches = map (x: patch-src + x) (readLinesToList ./config/pjsip_patches);
> +
> +      meta = {
> +        knownVulnerabilities = [ "CVE-2022-39269" "CVE-2022-39244" ];
> +      } // old.meta;

Ok, I did that in https://github.com/NixOS/nixpkgs/pull/198068.
