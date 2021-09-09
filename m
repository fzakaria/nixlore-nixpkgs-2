From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 21:30:47 +0000
Message-ID: <137133.rc705712060@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705228691@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705228691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705712060
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  nativeBuildInputs = [ pkgs.makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/ $out/.bin-wrapped
> +    mv lnxrouter $out/.bin-wrapped/lnxrouter
> +    makeWrapper $out/.bin-wrapped/lnxrouter $out/bin/lnxrouter --prefix PATH : ${binPath}

`wrapProgram` seems to rename the original executable to `.<exe-name>-wrapped` and then create a script with the original `<exe-name>` that sets up the environment and then `exec`s the `.<exe-name>-wrapped`.

The `linux-router` executable (a bash script) uses it's exe name for the `--help` text. See the first and last line here:

https://github.com/garywill/linux-router/blob/c2b21bb3913c6f775893fe1bfedffaa8dcd39b03/lnxrouter#L5-L17
```bash
PROGNAME="$(basename $0)"

export LC_ALL=C

SCRIPT_UMASK=0122
umask $SCRIPT_UMASK

usage() {
    cat << EOF
linux-router $VERSION (https://github.com/garywill/linux-router)
Released under LGPL, with no warranty. Use on your own risk.
Usage: $PROGNAME <options>
```
The `$0` contains the path to the script file which is renamed by `wrapProgram` so that it is now `/nix/store/<hash>-linux-router-<version>/bin/.linux-router-wrapped`. Then `basename` then gets the `.linux-router-wrapped` name which is then used in the last line for the usage example.
