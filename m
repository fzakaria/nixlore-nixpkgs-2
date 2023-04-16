From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Support building `syncthingtray` on Darwin
Date: Sun, 16 Apr 2023 11:27:45 +0000
Message-ID: <226213.rc1167839477@nixpkgs.nixlore.dev>
In-Reply-To: <226213.patch.9da70d133f18@nixpkgs.nixlore.dev>
References: <226213@nixpkgs.nixlore.dev> <226213.patch.9da70d133f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226213#discussion_r1167839477
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -59,7 +61,8 @@ mkDerivation rec {
>    ;
>  
>    # No tests are available by upstream, but we test --help anyway
> -  doInstallCheck = true;
> +  # Don't test on Darwin because output is .app
> +  doInstallCheck = stdenv.isLinux;

Same here.
