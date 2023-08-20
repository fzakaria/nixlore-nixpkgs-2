From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Sun, 20 Aug 2023 19:06:38 +0000
Message-ID: <248866.rc1299422287@nixpkgs.nixlore.dev>
In-Reply-To: <248866.rc1299299962@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev> <248866.rc1299299962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#discussion_r1299422287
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

Thank you for figuring that out. This was merged without that change, but we should add this in a separate commit.
