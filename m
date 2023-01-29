From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ismartgate: 4.0.4 -> 5.0.0
Date: Sun, 29 Jan 2023 09:27:27 +0000
Message-ID: <213074.rc1089910503@nixpkgs.nixlore.dev>
In-Reply-To: <213074.patch.3175a4d99fd6@nixpkgs.nixlore.dev>
References: <213074@nixpkgs.nixlore.dev> <213074.patch.3175a4d99fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213074#discussion_r1089910503
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ismartgate/default.nix b/pkgs/development/python-modules/ismartgate/default.nix
> @@ -1,66 +1,58 @@
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace '"pytest-runner>=5.2",' ""
> -  '';
> +  checkInputs = [
> +    pytest-runner
> +    typing-extensions

This is a [run-time requirement](https://github.com/bdraco/ismartgate/blob/v5.0.0/ismartgate/cli.py#L11) for the CLI part.
