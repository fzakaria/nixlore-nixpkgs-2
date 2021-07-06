From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vk-cli: init at 0.7.6
Date: Tue, 06 Jul 2021 15:11:04 +0000
Message-ID: <128906.rc664646240@nixpkgs.nixlore.dev>
In-Reply-To: <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
References: <128906@nixpkgs.nixlore.dev> <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128906#discussion_r664646240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mv $TMP/vk-0.7.6-64-bin vk-cli
> +    install -D vk-cli --target-directory=$out/bin/
> +  '';
> +
> +  postFixup = ''
> +    patchelf $out/bin/vk-cli \
> +    --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +    --set-rpath "${lib.makeLibraryPath [ curl zulip glibc ]}"

```suggestion
    patchelf $out/bin/vk-cli \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "${lib.makeLibraryPath [ curl zulip glibc ]}"
```
