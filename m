From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 19:00:16 +0000
Message-ID: <145507.rc747745999@nixpkgs.nixlore.dev>
In-Reply-To: <145507.rc747699060@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.rc747699060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747745999
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -219,23 +219,12 @@ let
> [...]
> -
> -          nixpkgs-fmt $out
> -        '';
> +  mergedConfig = pkgs.mergeNixOSModules {
> +      name = "configuration.nix";
> +      moduleFiles = [
> +      fileSystemsCfgFile
> +    ] ++ lib.optional (configFile != null) configFile;

Just kidding, vscode was hiding part of the whitespace diff.
