From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Sun, 20 Aug 2023 04:56:55 +0000
Message-ID: <248866.rc1299299962@nixpkgs.nixlore.dev>
In-Reply-To: <248866.patch.9c363cc83f9e@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev> <248866.patch.9c363cc83f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#discussion_r1299299962
X-GitHub-Login: anund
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

`<($out/bin/pip completion --zsh --no-cache-dir)` will properly clear the warning about `.cache/pip` not being writable. zsh may not work until https://github.com/pypa/pip/issues/12166 is closed. (given pip is at the bottom of ~40000 packages leaving it in seems fine)
