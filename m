From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 03 Dec 2021 23:58:16 +0000
Message-ID: <144772.rc762350385@nixpkgs.nixlore.dev>
In-Reply-To: <144772.rc762350023@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.rc762350023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r762350385
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix b/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +buildFHSUserEnv {
> +  name = "${arduino-core-unwrapped.pname}-${arduino-core-unwrapped.version}";
> +
> +  targetPkgs =
> +    pkgs: (with pkgs; [
> +      ncurses
> +      arduino-core-unwrapped

same problem with the parameter: `withTeensyduino` as for `withGui`. The package `arduino-core-unwrapped` will always be the same, but should be a different one for each package.
