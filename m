From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] home-assistant: 2021.6.6 -> 2021.7.0
Date: Thu, 08 Jul 2021 13:20:25 +0000
Message-ID: <129644.rc666186134@nixpkgs.nixlore.dev>
In-Reply-To: <129644.rc666183409@nixpkgs.nixlore.dev>
References: <129644@nixpkgs.nixlore.dev> <129644.rc666183409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129644#discussion_r666186134
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -50,19 +50,25 @@ let
> [...]
>                  sha256 = "0jpgd0rk91si93857mjrizan5gc42kj1q4fi4160qgk68la88fl9";
>                };
> -              buildInputs = [ self.nose ];
> -              checkPhase = "nosetests";
> +              pythonImportsCheck = [
> +                "zeroconf"
> +              ];
> +              buildInputs = with self; [

Yeah, for some reason it fails when I move it over to checkInputs, quite odd.

Ultimately this does not fix octoprint, just prevents eval issues.
