From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Wed, 20 Oct 2021 23:38:51 +0000
Message-ID: <141567.rc733218988@nixpkgs.nixlore.dev>
In-Reply-To: <141567.rc730460450@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev> <141567.rc730460450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#discussion_r733218988
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -11,18 +11,34 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Tools to manipulate patch files";
>      homepage = "http://cyberelk.net/tim/software/patchutils";
>      license = licenses.gpl2Plus;
>      platforms = platforms.all;
> -    executables = [ "combinediff" "dehtmldiff" "editdiff" "espdiff"
> -      "filterdiff" "fixcvsdiff" "flipdiff" "grepdiff" "interdiff" "lsdiff"
> -      "recountdiff" "rediff" "splitdiff" "unwrapdiff" ];

it should be removed from there and from `pkgs/stdenv/generic/check-meta.nix`
i searched hydra and nix source code and didn't find anything that uses it
