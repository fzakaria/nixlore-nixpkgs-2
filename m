From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Thu, 20 Aug 2020 08:55:17 +0000
Message-ID: <91766.rc473783498@nixpkgs.nixlore.dev>
In-Reply-To: <91766.rc472995595@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.rc472995595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r473783498
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  preBuild = "cd projects";
> +
> +  makeFlags =
> +    stdenv.lib.optionals stdenv.isLinux  [ "PLATFORM=DEB" ] ++
> +    stdenv.lib.optionals stdenv.isDarwin [
> +      "PLATFORM=OSX"
> +      "CXX=${stdenv.cc.targetPrefix}cc" # use clang, not g++

```sh
substituteInPlace projects/base_rules --replace ":=" "?="
```
might indeed be enough to resolve this whole thing? I tried using `clangStdenv` on Linux with this change and it correctly started using `clang++` (though the build didn't get far, but Clang might just not be supported for the Linux build). For giggles I tried cross-compiling for mingw32 and that correctly picked up `i686-w64-mingw32-g++` as well (also fails although technically supported, afew things about the Windows part seem unmaintained so prolly not worth the effort).
