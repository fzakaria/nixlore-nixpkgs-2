From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] pjsip: add patches for CVE-2022-39269 & CVE-2022-39244
Date: Fri, 28 Oct 2022 02:44:15 +0000
Message-ID: <198154.rc1007555163@nixpkgs.nixlore.dev>
In-Reply-To: <198154@nixpkgs.nixlore.dev>
References: <198154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198154#discussion_r1007555163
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

According to upstream, jami is not affected by this CVE. Not sure if we can bump the version to `513a3f14c44b2c2652f9219ec20dea64b236b713` where the patch is applied.
