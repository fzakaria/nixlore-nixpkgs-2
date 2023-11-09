From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Thu, 09 Nov 2023 12:14:45 +0000
Message-ID: <160346.rc1387918739@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc1387406218@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc1387406218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1387918739
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +with home-assistant.python.pkgs; let
> +  manifestRequirementsCheckHook = import ./manifest-requirements-check-hook.nix {
> +    inherit makeSetupHook;
> +    inherit (home-assistant) python;
> +  };
> +in buildPythonPackage ({
> +  inherit pname version format src;

This is a bit of a red-herring. I see now that patches should be included with the set update on line 36... I do not know why, but passing an array of patches to buildHomeAssistantComponent does not seem to apply the patches (this previously worked when I passed them to stdenvNoCC.mkDerivation and symlinked the result to /var/lib/hass/custom_components/${X}).
