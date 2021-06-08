From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.reglang: init at 1.1.2
Date: Tue, 08 Jun 2021 06:33:01 +0000
Message-ID: <126106.rc647149722@nixpkgs.nixlore.dev>
In-Reply-To: <126106.patch.9116b718439b@nixpkgs.nixlore.dev>
References: <126106@nixpkgs.nixlore.dev> <126106.patch.9116b718439b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126106#discussion_r647149722
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/reglang/default.nix b/pkgs/development/coq-modules/reglang/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  release."1.1.2".sha256 = "sha256-SEnMilLNxh6a3oiDNGLaBr8quQ/nO2T9Fwdf/1il2Yk=";
> +
> +  inherit version;
> +  defaultVersion = with versions; switch coq.coq-version [
> +    { case = isEq "8.13"; out = "1.1.2"; }
> +    { case = isEq "8.12"; out = "1.1.2"; }
> +    { case = isEq "8.11"; out = "1.1.2"; }
> +    { case = isEq "8.10"; out = "1.1.2"; }

Maybe you can use a range of versions here.
