From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Sat, 21 Jan 2023 15:01:49 +0000
Message-ID: <211901.rc1083299168@nixpkgs.nixlore.dev>
In-Reply-To: <211901.patch.8220ac3380bb@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.patch.8220ac3380bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1083299168
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
> @@ -47,12 +50,14 @@ buildPythonPackage rec {
>      runHook postCheck
>    '';
>  
> -  pythonImportsCheck = [ "lsprotocol" ];
> +  pythonImportsCheck = [

non-blocking nit: it looks like `pythonImportsCheck` was already here before `python310Packages.lsprotocol: add pythonImportsCheck`

It would probably be simpler to just squash this commit into the init for lsp-protocol.
