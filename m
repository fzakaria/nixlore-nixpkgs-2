From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mlterm: darwin support
Date: Sat, 07 Nov 2020 17:15:07 +0000
Message-ID: <102226.rc519197863@nixpkgs.nixlore.dev>
In-Reply-To: <102226.rc519195776@nixpkgs.nixlore.dev>
References: <102226@nixpkgs.nixlore.dev> <102226.rc519195776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102226#discussion_r519197863
X-GitHub-Login: Atemu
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

I only copied this over from the original but I guess might as well change it.
