From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: refactor derivation
Date: Fri, 01 Jul 2022 17:40:29 +0000
Message-ID: <179747.rc912146292@nixpkgs.nixlore.dev>
In-Reply-To: <179747.rc911577316@nixpkgs.nixlore.dev>
References: <179747@nixpkgs.nixlore.dev> <179747.rc911577316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179747#discussion_r912146292
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
> @@ -1,22 +1,26 @@
> [...]
>    inherit (python3Packages) buildPythonApplication docutils pygobject3;
> +in
> +buildPythonApplication rec {
>    pname = "arandr";
>    version = "0.1.10";
> -  name = "${pname}-${version}";
> -in buildPythonApplication rec {
> -  inherit pname version;

> If keeping it works better in cases of override then it's not worth removing it

My point is: it doesn't.

The only way to make it easier to override is using the new `mkDerivation (finalAttrs: {})` introduced a few weeks ago, but this is still kinda of not recommended since we still are not sure if this is the way to go (from what I remember).
