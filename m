From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 16:46:20 +0000
Message-ID: <147429.rc757622519@nixpkgs.nixlore.dev>
In-Reply-To: <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757622519
X-GitHub-Login: jtojnar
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

We can make it unconditional, now that it was merged. That way updating will make it obvious the patch no longer applies.
