From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mlterm: darwin support
Date: Sat, 07 Nov 2020 16:51:27 +0000
Message-ID: <102226.rc519195776@nixpkgs.nixlore.dev>
In-Reply-To: <102226.patch.c6b47ff67838@nixpkgs.nixlore.dev>
References: <102226@nixpkgs.nixlore.dev> <102226.patch.c6b47ff67838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102226#discussion_r519195776
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -42,34 +59,41 @@ stdenv.mkDerivation rec {
> [...]
> - ] ++ stdenv.lib.optional (libssh2 == null) "--disable-ssh2";
> + ] ++ lib.optionals (!stdenv.isDarwin) [
> +   "--with-x=yes"
> +   "--with-gui=xlib,fb"
> +    "--enable-m17nlib" #character encodings
> + ] ++ lib.optionals stdenv.isDarwin [
> +    "--with-gui=quartz"
> + ] ++ lib.optional (libssh2 == null) "--disable-ssh2";

nitpick, let's use `optionals` here
```suggestion
 ] ++ lib.optionals (libssh2 == null) [ "--disable-ssh2" ];
```
