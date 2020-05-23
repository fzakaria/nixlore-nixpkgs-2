From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Sat, 23 May 2020 07:40:53 +0000
Message-ID: <88613.rc429523916@nixpkgs.nixlore.dev>
In-Reply-To: <88613.patch.118667420dc3@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.patch.118667420dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429523916
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -1,25 +1,53 @@
> [...]
> +  propagatedBuildInputs = [
> +    appdirs
> +    distlib
> +    filelock
> +    six
> +  ] ++ lib.optionals (pythonOlder "3.3") [
> +    contextlib2
> +  ] ++ lib.optionals (pythonOlder "3.4" && !lib.stdenv.isWindows) [

There’s no `lib.stdenv`; I think you mean `!stdenv.hostPlatform.isWindows`?
