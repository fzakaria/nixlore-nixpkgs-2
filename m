From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 07:32:58 +0000
Message-ID: <172736.rc872085501@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872084429@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872084429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872085501
X-GitHub-Login: roberth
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

This probably creates a huge layer because you're touching all those paths.
