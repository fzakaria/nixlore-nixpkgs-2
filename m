From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sat, 21 Jan 2023 13:21:43 +0000
Message-ID: <211598.rc1083289260@nixpkgs.nixlore.dev>
In-Reply-To: <211598.rc1083090681@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.rc1083090681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083289260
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

> a minimum of tests (like import checks) seems sensible to keep as a security net

Fair enough.

> we'd still have to remove these check inputs

Disabling `doCheck` does that automatically.
