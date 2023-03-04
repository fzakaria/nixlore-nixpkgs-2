From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taskwarrior: cleanup postInstall
Date: Sat, 04 Mar 2023 23:07:44 +0000
Message-ID: <219544.rc1125571030@nixpkgs.nixlore.dev>
In-Reply-To: <219544.rc1125562966@nixpkgs.nixlore.dev>
References: <219544@nixpkgs.nixlore.dev> <219544.rc1125562966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219544#discussion_r1125571030
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
> @@ -26,10 +26,11 @@ stdenv.mkDerivation rec {
>    checkTarget = "test";
>  
>    postInstall = ''
> -    mkdir -p "$out/share/bash-completion/completions"
> -    ln -s "../../doc/task/scripts/bash/task.sh" "$out/share/bash-completion/completions/task.bash"
> -    mkdir -p "$out/share/fish/vendor_completions.d"
> -    ln -s "../../../share/doc/task/scripts/fish/task.fish" "$out/share/fish/vendor_completions.d/"
> +    installShellCompletion --bash $out/share/doc/task/scripts/bash/task.sh

Good point! Thanks.
