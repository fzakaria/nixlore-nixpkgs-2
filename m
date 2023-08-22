From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Tue, 22 Aug 2023 03:47:41 +0000
Message-ID: <248866.rc1300871039@nixpkgs.nixlore.dev>
In-Reply-To: <248866.rc1299299962@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev> <248866.rc1299299962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#discussion_r1300871039
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -14,40 +16,46 @@
> [...]
>    # Pip wants pytest, but tests are not distributed
>    doCheck = false;
> 
> +  postInstall = ''
> +    installShellCompletion --cmd pip \
> +      --bash <($out/bin/pip completion --bash) \
> +      --fish <($out/bin/pip completion --fish) \
> +      --zsh <($out/bin/pip completion --zsh)

Thank you, I appreciate you creating that PR. I'm sorry I hadn't found the time yet today.
