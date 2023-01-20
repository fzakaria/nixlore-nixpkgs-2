From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Fri, 20 Jan 2023 22:07:58 +0000
Message-ID: <211598.rc1083090681@nixpkgs.nixlore.dev>
In-Reply-To: <211598.patch.150a9864c096@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.patch.150a9864c096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083090681
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -43,6 +46,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      psutil
>      py
> +  ] ++ lib.optionals (! disableTests) [

Why not `doCheck = !disableTests;`?
