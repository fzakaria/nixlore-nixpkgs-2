From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Fri, 16 Oct 2020 12:08:07 +0000
Message-ID: <100450.rc506348636@nixpkgs.nixlore.dev>
In-Reply-To: <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r506348636
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  rev = "c73a4718cbff7048373a63db32068482e5fd11ef";
> +  sha256 = "0nr20mvvmmg8ii8f2rljd7iv2szplcfjn40rpy6llkmf705mwr1k";
> +
> +in stdenv.mkDerivation {
> +  pname = "tg_owt";
> +  version = "git-${rev}";

FYI: Normally https://nixos.org/manual/nixpkgs/stable/#sec-package-naming applies:
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

But in this case it shouldn't really matter since `tg_owt` is only an "internal" package for `tdesktop`.
