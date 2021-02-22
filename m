From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: enable tests and fix version output
Date: Mon, 22 Feb 2021 11:56:58 +0000
Message-ID: <113304.rc580193276@nixpkgs.nixlore.dev>
In-Reply-To: <113304.rc578082352@nixpkgs.nixlore.dev>
References: <113304@nixpkgs.nixlore.dev> <113304.rc578082352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113304#discussion_r580193276
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gdu/default.nix b/pkgs/tools/system/gdu/default.nix
> @@ -1,32 +1,41 @@
> [...]
> +
>    postInstall = ''
>      installManPage gdu.1
>    '';
>  
> -  # tests fail if the version is set
> -  doCheck = false;
> +  doCheck = !stdenv.isAarch64;

Done, thanks.
