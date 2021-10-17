From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] patchutils: add 0.4.2 variant + remove meta.executable + enable tests + fix inter-dependencies by wrapping
Date: Sun, 17 Oct 2021 18:58:43 +0000
Message-ID: <141567.rc730460450@nixpkgs.nixlore.dev>
In-Reply-To: <141567.patch.0db6ad7fc172@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev> <141567.patch.0db6ad7fc172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567#discussion_r730460450
X-GitHub-Login: bobvanderlinden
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

I wasn't aware of this meta attribute. I only see it used here: https://github.com/nixos/nixpkgs/blob/dcb501f99325920c7f9df536b738f863c12a165e/pkgs/os-specific/linux/autofs/default.nix#L48
I haven't found documentation on this, so I'm guessing it is fine to remove it to align with most other packages?
