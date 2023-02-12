From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 23:40:00 +0000
Message-ID: <215860.rc1103897300@nixpkgs.nixlore.dev>
In-Reply-To: <215860.patch.cb534023c0ee@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.patch.cb534023c0ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103897300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -91,17 +91,17 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
>  
>      # Create a symlink to dosbox manual instead of merely copying it
>      pushd $out/share/man/man1/
> -    mv dosbox.1.gz ${pname}.1.gz
> -    ln -s ${pname}.1.gz dosbox.1.gz
> +    mv dosbox.1.gz ${self.pname}.1.gz
> +    ln -s ${self.pname}.1.gz dosbox.1.gz

We could get away here with swapping the file and the symlink and reducing this to one command.
