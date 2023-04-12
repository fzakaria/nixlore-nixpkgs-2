From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_stern:_use_can_execute_to_generate_files_if_pos?= =?utf-8?q?sible_even_when_cross_=E2=80=A6?=
Date: Wed, 12 Apr 2023 08:52:25 +0000
Message-ID: <225363.rc1163827163@nixpkgs.nixlore.dev>
In-Reply-To: <225363.rc1161263401@nixpkgs.nixlore.dev>
References: <225363@nixpkgs.nixlore.dev> <225363.rc1161263401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225363#discussion_r1163827163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
> @@ -19,12 +17,11 @@ buildGoModule rec {
> [...]
> -    [ "-s" "-w" "-X github.com/stern/stern/cmd.version=${version}" ];
> +  ldflags = [ "-s" "-w" "-X github.com/stern/stern/cmd.version=${version}" ];
>  
> -  postInstall =
> -    let stern = if isCrossBuild then buildPackages.stern else "$out";
> -    in
> +  postInstall = let
> +    stern = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then buildPackages.stern else "$out";

Should we maybe assert this? Probably not but it's bad style.
