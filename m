From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Tue, 07 Dec 2021 19:09:32 +0000
Message-ID: <141142.rc764287826@nixpkgs.nixlore.dev>
In-Reply-To: <141142.patch.cc733c14dd34@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev> <141142.patch.cc733c14dd34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#discussion_r764287826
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

Would you expect that those args could override PATH and LD_LIBRARY_PATH but not JDK_HOME, etc?
