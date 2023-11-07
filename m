From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 22:34:51 +0000
Message-ID: <160346.rc1385676611@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.31e60c2fbbb6@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.31e60c2fbbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1385676611
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +let
> +  pythonCheckInterpreter = python.interpreter;
> +in makeSetupHook {
> +  name = "manifest-requirements-check-hook";
> +  substitutions = {
> +    inherit pythonCheckInterpreter;
> +    checkRequirements = ./check_manifest.py;

checkManifest
