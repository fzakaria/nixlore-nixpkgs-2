From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vk-cli: init at 0.7.6
Date: Fri, 30 Jul 2021 09:51:06 +0000
Message-ID: <128906.rc679800365@nixpkgs.nixlore.dev>
In-Reply-To: <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
References: <128906@nixpkgs.nixlore.dev> <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128906#discussion_r679800365
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mv $TMP/vk-${version}-64-bin vk-cli
> +    install -D vk-cli --target-directory=$out/bin/
> +  '';
> +
> +  postFixup = ''
> +    patchelf $out/bin/vk-cli \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${lib.makeLibraryPath [ curl zulip glibc ]}"

What does this depend on `zulip` for? `zulip` is an application; it does not have any libraries.

#132052
