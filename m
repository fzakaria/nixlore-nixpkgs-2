From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: doesn't need ctypes.util.find_library() patch
Date: Mon, 10 Jan 2022 00:01:17 +0000
Message-ID: <151137.rc780849442@nixpkgs.nixlore.dev>
In-Reply-To: <151137.rc780790521@nixpkgs.nixlore.dev>
References: <151137@nixpkgs.nixlore.dev> <151137.rc780790521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151137#discussion_r780849442
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -240,6 +240,7 @@ in with passthru; stdenv.mkDerivation {
>    ] ++ optionals (pythonAtLeast "3.9" && stdenv.isDarwin) [
>      # Stop checking for TCL/TK in global macOS locations
>      ./3.9/darwin-tcl-tk.patch
> +  ] ++ optionals (isPy39 && stdenv.isDarwin) [

On second thought, this LGTM. The build will fail when we backport and we will remove the patch then.
