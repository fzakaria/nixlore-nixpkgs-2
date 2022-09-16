From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: use buildDotnetModule, add update script
Date: Fri, 16 Sep 2022 18:54:42 +0000
Message-ID: <191541.rc973307263@nixpkgs.nixlore.dev>
In-Reply-To: <191541.patch.23b5641bba7d@nixpkgs.nixlore.dev>
References: <191541@nixpkgs.nixlore.dev> <191541.patch.23b5641bba7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191541#discussion_r973307263
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -233,7 +200,6 @@ stdenv.mkDerivation rec {
>      install -m755 src/Misc/layoutroot/env.sh                   $out/lib/
>  
>      # Rewrite reference in helper scripts from bin/ to lib/
> -    substituteInPlace $out/lib/run.sh    --replace '"$DIR"/bin' '"$DIR"/lib'

This removal should be the only functional change to the package. I removed the line because it complained `"$DIR"/bin` doesn't exist in that file.
