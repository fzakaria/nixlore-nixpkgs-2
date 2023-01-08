From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: fix build on darwin
Date: Sun, 08 Jan 2023 23:04:58 +0000
Message-ID: <208744.rc1064217094@nixpkgs.nixlore.dev>
In-Reply-To: <208744.rc1064215084@nixpkgs.nixlore.dev>
References: <208744@nixpkgs.nixlore.dev> <208744.rc1064215084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208744#discussion_r1064217094
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -260,7 +260,7 @@ in with passthru; stdenv.mkDerivation {
>    ] ++ optionals (pythonAtLeast "3.9" && pythonOlder "3.11" && stdenv.isDarwin) [
>      # Stop checking for TCL/TK in global macOS locations
>      ./3.9/darwin-tcl-tk.patch
> -  ] ++ optionals (isPy3k && hasDistutilsCxxPatch) [
> +  ] ++ optionals (isPy3k && hasDistutilsCxxPatch && pythonOlder "3.12") [

`hasDistutilsCxxPatch = !(stdenv.cc.isGNU or false)` evaluates to false on Linux, so the failure cannot be due to this PR.
