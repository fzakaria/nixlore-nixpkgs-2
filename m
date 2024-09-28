From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csh: init at 20230828
Date: Sat, 28 Sep 2024 08:16:00 +0000
Message-ID: <260470.rc1779442001@nixpkgs.nixlore.dev>
In-Reply-To: <260470.rc1359801884@nixpkgs.nixlore.dev>
References: <260470@nixpkgs.nixlore.dev> <260470.rc1359801884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260470#discussion_r1779442001
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csh/package.nix b/pkgs/by-name/cs/csh/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  autoPatchelfHook,
> +  libbsd,
> +}: let
> +  inherit (stdenvNoCC.hostPlatform) system;
> +  selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");

I'm unsure where you'd want it here in the throw output, to avoid further back and forth could you give a suggestion for a string you'd accept?
