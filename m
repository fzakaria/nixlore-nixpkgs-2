From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Sat, 21 Jan 2023 12:50:22 +0000
Message-ID: <211598.rc1083286288@nixpkgs.nixlore.dev>
In-Reply-To: <211598.rc1083090681@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.rc1083090681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1083286288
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

a minimum of tests (like import checks) seems sensible to keep as a security net. we'd still have to remove these check inputs because even if they're not used they'll pull in a huge amount of stuff, and at the time of writing the pull request a dependency failed its own checks (breaking the entire manual build, even though markdown-it itself was totally fine).

this is obviously not the only way. other markdown parsers in other languages exist, we haven't checked all of them. markdown-it merely seemed like the best choice because it's the basis for the canonical MyST parser, but we're not going to fight to keep it if someone knows a better library to use.
