From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Thu, 16 Dec 2021 12:13:34 +0000
Message-ID: <141142.rc770484951@nixpkgs.nixlore.dev>
In-Reply-To: <141142.rc764287826@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev> <141142.rc764287826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#discussion_r770484951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -81,6 +81,7 @@ with stdenv; lib.makeOverridable mkDerivation rec {
>          stdenv.cc.cc.lib libsecret e2fsprogs
>          libnotify
>        ] ++ extraLdPath)}" \
> +      ${lib.concatStringsSep " " extraWrapperArgs} \

PATH and LD_LIBRARY_PATH is prefixed while all the other variables are overriden all the time.

I only realize now that they are not : separated variables. Should be fine I think.
