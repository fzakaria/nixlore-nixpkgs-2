From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 15:21:48 +0000
Message-ID: <172736.rc872514675@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872084429@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872084429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872514675
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +      in buildLayeredImage {
> +        inherit name tag;
> +        contents = [ setupPackage ];
> +
> +        fakeRootCommands = ''
> +          # Allows any user to create new directories in /tmp (for building)
> +          # and the Nix store (for the build result)
> +          chmod a+w+t .${storeDir} ./tmp

The output paths need to not exist beforehand, because derivations are expected to create the path, e.g. with `mkdir $out`, which would fail if the path existed already.
