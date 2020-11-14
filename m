From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: fix path to jq
Date: Sat, 14 Nov 2020 01:07:10 +0000
Message-ID: <103737.rc523312953@nixpkgs.nixlore.dev>
In-Reply-To: <103737.patch.4074d4ad98fb@nixpkgs.nixlore.dev>
References: <103737@nixpkgs.nixlore.dev> <103737.patch.4074d4ad98fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103737#discussion_r523312953
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -27,6 +27,7 @@ buildPythonPackage rec {
>      pyyaml
>      xmltodict
>      argcomplete
> +    jq

if the package is "shelling" out to it, this should be patched in the source to do so. Otherwise there's no guarantee that it will work when imported as a python module.
