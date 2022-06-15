From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sx: migrate to resholve.mkDerivation
Date: Wed, 15 Jun 2022 08:02:32 +0000
Message-ID: <177697.rc897662467@nixpkgs.nixlore.dev>
In-Reply-To: <177697.rc897411038@nixpkgs.nixlore.dev>
References: <177697@nixpkgs.nixlore.dev> <177697.rc897411038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177697#discussion_r897662467
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sx/default.nix b/pkgs/tools/X11/sx/default.nix
> @@ -11,20 +18,28 @@ stdenv.mkDerivation rec {
> [...]
> -  postInstall = ''
> -    wrapProgram $out/bin/sx \
> -      --prefix PATH : ${lib.makeBinPath [ coreutils util-linux xorgserver xauth ]}
> -  '';
> +  solutions = {
> +    sx = {
> +      scripts = [ "bin/sx" ];
> +      interpreter = "${bash}/bin/sh";

Yeah, I used `${bash}/bin/sh` explicitly here because `sh` is what upstream expects, not `bash`. Remember that this is not a simple symlink, it also activates the [Bash POSIX mode](https://www.gnu.org/software/bash/manual/html_node/Bash-POSIX-Mode.html).
