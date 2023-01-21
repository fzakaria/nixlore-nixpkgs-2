From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sat, 21 Jan 2023 13:32:58 +0000
Message-ID: <211598.rc1083290722@nixpkgs.nixlore.dev>
In-Reply-To: <211598.rc1083090681@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.rc1083090681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083290722
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -43,6 +46,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      psutil
>      py
> +  ] ++ lib.optionals (! disableTests) [

> Disabling `doCheck` does that automatically.

just that apparently wasn't enough when we still had this as a set of overrides in make-options-docs, putting it in the derivation itself seems to work. :thinking: would still like to keep a minimal set of tests though even if we just used the flag wrong.
