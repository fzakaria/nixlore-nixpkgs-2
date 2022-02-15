From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openfortivpn: fix on darwin
Date: Tue, 15 Feb 2022 12:05:15 +0000
Message-ID: <142854.rc806760010@nixpkgs.nixlore.dev>
In-Reply-To: <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev> <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854#discussion_r806760010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
> @@ -1,9 +1,12 @@
> [...]
> +, ppp
> +, systemd
> +}:
>  
>  let
> -  withSystemd = stdenv.isLinux && !(systemd == null);
> +  withSystemd = stdenv.isLinux;
> +  withPpp     = stdenv.isLinux;

Normally we expose those options as inputs for convince.
