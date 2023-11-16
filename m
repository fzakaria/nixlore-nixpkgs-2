From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 16 Nov 2023 21:48:11 +0000
Message-ID: <108063.rc1396389726@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1396389726
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-manual-mmdoc/default.nix b/pkgs/tools/nix/nixpkgs-manual-mmdoc/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  name = "nixpkgs-minimal-manual";
> +
> +  src = builtins.filterSource (path: type: type == "directory" || builtins.match ".*\.md" path == [] || builtins.match ".*\.dot" path == []) ../../../../doc;
> +
> +  phases = [ "buildPhase" ];
> +
> +  buildPhase = ''

The other phases don't seem necessary here so use `buildCommand`, no need to `dontUnpack`
```suggestion
  buildCommand = ''
```
