From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mov-cli: unstable-2022-06-30 -> 1.3.8
Date: Mon, 22 May 2023 01:58:07 +0000
Message-ID: <229837.rc1199879940@nixpkgs.nixlore.dev>
In-Reply-To: <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
References: <229837@nixpkgs.nixlore.dev> <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229837#discussion_r1199879940
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
> @@ -1,29 +1,54 @@
> [...]
> +  pkgs,
> +  python3,
> +  fetchFromGitHub,
> +  fetchPypi,
> +}: let
> +  my-python-packages = [
> +    (
> +      python3.pkgs.buildPythonPackage rec {

In general, we try not to have a library and its' dependencies all in one file. This should probably get split out and put into `pkgs/development/python-modules`.
