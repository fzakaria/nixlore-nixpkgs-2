From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: honor systemdSupport
Date: Sun, 20 Feb 2022 10:44:12 +0000
Message-ID: <160979.rc810605277@nixpkgs.nixlore.dev>
In-Reply-To: <160979.patch.43f8a58df85d@nixpkgs.nixlore.dev>
References: <160979@nixpkgs.nixlore.dev> <160979.patch.43f8a58df85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160979#discussion_r810605277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -189,8 +195,10 @@ stdenv.mkDerivation rec {
>      "-DUSE_APPLE_ICU=OFF"
>      "-DUSE_OPENGL_OR_ES=OFF"
>      "-DUSE_SYSTEM_MALLOC=ON"
> -  ] ++ lib.optionals (!stdenv.isLinux) [
> +  ] ++ lib.optionals (!systemdSupport) [
>      "-DUSE_SYSTEMD=OFF"
> +  ] ++ lib.optionals (!dbusSupport) [
> +    "-DDBUS_PROXY_EXECUTABLE=true"    # webkitgtk has a false bubblewrap->dbus dependency; this fixes it

I do not think this is a false dependency. The sandbox will [try to bind it](https://github.com/WebKit/WebKit/blob/2dbb11247d999671af1c8bd14837fcf4961e1c53/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp#L682) and fail:

```ShellSession
$ nix shell -f ~/Projects/nixpkgs bubblewrap -c bwrap --ro-bind true true hello
bwrap: Can't find source path true: No such file or directory
```

And even if we replace it with something like `${coreutils}/bin/true`, that will not be on `PATH` in the sandbox, likely rendering webkit unusable.
