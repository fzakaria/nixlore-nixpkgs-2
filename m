From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Sat, 08 Oct 2022 08:08:47 +0000
Message-ID: <194833.rc990608949@nixpkgs.nixlore.dev>
In-Reply-To: <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r990608949
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -1,41 +1,60 @@
> [...]
> +
>    # the release tarballs are different from the git checkout!
> -  src = fetchurl {
> +  src = if isQt6 then
> +    fetchFromGitHub {
> +      owner = "qutebrowser";
> +      repo = "qutebrowser";
> +      rev = "5e11e6c7d413cf5c77056ba871a545aae1cfd66a";

Can you add a comment that says this commit is the [qt6-v2](https://github.com/qutebrowser/qutebrowser/compare/qt6-v2) branch?
