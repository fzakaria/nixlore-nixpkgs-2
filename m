From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 17:10:43 +0000
Message-ID: <147429.rc757632686@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757622519@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757622519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757632686
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -15,12 +16,19 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "dbus";
>    version = "1.12.20";
>  
> +  ## WARNING when updating:
> +  # AC_PATH_XTRA patch below should be included

Should be fixed now, though I didn't had to time the build because it triggered a massive rebuild.
