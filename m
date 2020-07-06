From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.1.1 -> 1.2.0
Date: Mon, 06 Jul 2020 11:17:11 +0000
Message-ID: <92375.rc450152853@nixpkgs.nixlore.dev>
In-Reply-To: <92375.patch.fb391e5dc562@nixpkgs.nixlore.dev>
References: <92375@nixpkgs.nixlore.dev> <92375.patch.fb391e5dc562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92375#discussion_r450152853
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -1,50 +1,57 @@
> [...]
>      $out/bin/op --version
>    '';
>  
> +  postInstall = ''
> +    $out/bin/op completion bash > op.bash
> +    $out/bin/op completion zsh > op.zsh
> +    installShellCompletion op.{bash,zsh}
> +  '';

I didn't look at the rest of the derivation yet and it seems that it already has an `installPhase`, so these can just go there.
