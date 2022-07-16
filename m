From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: return autoupdater
Date: Sat, 16 Jul 2022 08:56:07 +0000
Message-ID: <169493.rc922654584@nixpkgs.nixlore.dev>
In-Reply-To: <169493.rc922518279@nixpkgs.nixlore.dev>
References: <169493@nixpkgs.nixlore.dev> <169493.rc922518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169493#discussion_r922654584
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -95,6 +95,11 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    url = "https://github.com/bottlesdevs/Bottles.git";

This will produce next url `https://github.com/bottlesdevs/bottles/archive/2022.5.28-trento-3.tar.gz` instead of expected, because as default fetchFromGitHub using fetchzip and useFetchGit (see next lines) not enabled
https://github.com/NixOS/nixpkgs/blob/385a38d1f6623797ba912c1e3d0dcfd2f965c09b/pkgs/build-support/fetchgithub/default.nix#L27-L30
https://github.com/NixOS/nixpkgs/blob/385a38d1f6623797ba912c1e3d0dcfd2f965c09b/pkgs/build-support/fetchgithub/default.nix#L48-L53
And I don't sure we should change this
