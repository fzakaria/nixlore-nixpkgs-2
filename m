From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Thu, 18 Aug 2022 19:06:18 +0000
Message-ID: <181171.rc949503998@nixpkgs.nixlore.dev>
In-Reply-To: <181171.patch.e30465104b94@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev> <181171.patch.e30465104b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949503998
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio1.nix
> @@ -77,7 +73,7 @@ stdenv.mkDerivation rec {
>        -not -path '*/resources/*' | \
>      while IFS= read -r f ; do
>        wrapProgram $f \
> -        --prefix PATH : "${binPath}" \
> +        --suffix PATH : "${lib.makeBinPath [ xdg-utils zenity ffmpeg ]}" \

Since this PR is focused on `xdg-utils`, I think we should still leave the non `xdg-utils` packages with `--prefix`. I think suffix should only really be used for "system dependencies", or for anything that acts a proxy to dependencies that are configured by the system.
