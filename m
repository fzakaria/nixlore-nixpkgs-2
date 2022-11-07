From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Mon, 07 Nov 2022 13:00:30 +0000
Message-ID: <199894.rc1015393531@nixpkgs.nixlore.dev>
In-Reply-To: <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1015393531
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -1,67 +1,89 @@
> [...]
> +  ''
> +  + lib.optionalString cudaSupport ''
> +    addOpenGLRunpath $out/bin/nvtop
> +  '';
>  
> -  doCheck = true;
> +  passthru = {
> +    updateScript = nix-update-script {

Is it needed for r-ryantm bot to start auto-updating the package?
