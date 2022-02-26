From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: honor systemdSupport
Date: Sat, 26 Feb 2022 21:26:57 +0000
Message-ID: <160979.rc815355964@nixpkgs.nixlore.dev>
In-Reply-To: <160979.patch.43f8a58df85d@nixpkgs.nixlore.dev>
References: <160979@nixpkgs.nixlore.dev> <160979.patch.43f8a58df85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160979#discussion_r815355964
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -161,7 +162,9 @@ stdenv.mkDerivation rec {
>    ) ++ lib.optionals stdenv.isLinux [
>      bubblewrap
>      libseccomp
> +  ] ++ lib.optionals systemdSupport [
>      systemd
> +  ] ++ lib.optionals stdenv.isLinux [

not needed, instead move the dependencies to the above isLinux

btw add your commit email to your github account so the commits get associated with your account
