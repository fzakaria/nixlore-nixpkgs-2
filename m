From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Fri, 20 Oct 2023 19:19:03 +0000
Message-ID: <108063.rc1367411145@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1367411145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-manual-mmdoc/default.nix b/pkgs/tools/nix/nixpkgs-manual-mmdoc/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenvNoCC, mmdoc, nixpkgs-manual-lib-docs }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  name = "nixpkgs-minimal-manual";
> +
> +  src = builtins.filterSource (path: type: type == "directory" || builtins.match ".*\.md" path == [] || builtins.match ".*\.dot" path == []) ../../../../doc;
> +
> +  phases = [ "buildPhase" ];

Please don't overwrite phases in packages and instead disable the phases which break the build our are really not wanted.
