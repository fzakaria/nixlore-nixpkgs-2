From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Wed, 04 May 2022 22:05:53 +0000
Message-ID: <170726.rc865423488@nixpkgs.nixlore.dev>
In-Reply-To: <170726.patch.0ffb521ac872@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.patch.0ffb521ac872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r865423488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
> @@ -1,29 +1,30 @@
> -{ lib, fetchFromGitHub, python3Packages, openvpn, dialog, iptables }:
> +{ lib, fetchFromGitHub, python3Packages, dialog }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  inherit (python3Packages) buildPythonApplication pythonOlder pythondialog protonvpn-nm-lib;

We could use python3Packages.callPackages in top-level to avoid this.
