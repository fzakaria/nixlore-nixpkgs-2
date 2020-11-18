From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] firefox: 82.0.3 -> 83.0, firefox-esr: 78.4.1esr -> 78.5.0esr, nss: 3.56 -> 3.58, cacert refactor
Date: Wed, 18 Nov 2020 15:24:41 +0000
Message-ID: <104176.rc526174204@nixpkgs.nixlore.dev>
In-Reply-To: <104176.patch.c1cfe8b84eda@nixpkgs.nixlore.dev>
References: <104176@nixpkgs.nixlore.dev> <104176.patch.c1cfe8b84eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104176#discussion_r526174204
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -116,12 +118,37 @@ buildStdenv.mkDerivation ({
>  
>    patches = [
>      ./env_var_for_system_dir.patch
> -  ] ++ lib.optional pipewireSupport
> +  ] ++
> +
> +  # there are two flavors of pipewire support
> +  # The patches for the ESR release and the patches for the current stable

this paragraph looks weird. I should reflow/refromat/reword it.
