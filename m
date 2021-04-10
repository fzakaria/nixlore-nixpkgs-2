From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: fix cross; clarify license
Date: Sat, 10 Apr 2021 11:13:29 +0000
Message-ID: <118930.rc611031843@nixpkgs.nixlore.dev>
In-Reply-To: <118930.patch.25628c6454b8@nixpkgs.nixlore.dev>
References: <118930@nixpkgs.nixlore.dev> <118930.patch.25628c6454b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118930#discussion_r611031843
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cvs/default.nix b/pkgs/applications/version-management/cvs/default.nix
> @@ -28,14 +28,21 @@ stdenv.mkDerivation {
>      done
>    '';
>  
> -  buildInputs = [ nano ];
> +  configureFlags = [
> +    "--with-editor=${nano}/bin/nano"
> +    "cvs_cv_func_printf_ptr=yes"

Btw: It might make sense to briefly document why `cvs_cv_func_printf_ptr=yes` is required (e.g. to fix the cross-compilation?) as that isn't obvious to me but I don't really mind.
