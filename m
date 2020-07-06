From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.1.1 -> 1.2.0
Date: Mon, 06 Jul 2020 11:57:26 +0000
Message-ID: <92375.rc450171073@nixpkgs.nixlore.dev>
In-Reply-To: <92375.rc450152853@nixpkgs.nixlore.dev>
References: <92375@nixpkgs.nixlore.dev> <92375.rc450152853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92375#discussion_r450171073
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

Hmpf, that's annoying, this is a precompiled binary, so it's not actually runnable yet. Moreover, moving this to `postFixup` doesn't work either, because auto-patchelf also runs during `postFixup`.

There are three obvious options, but I don't have any strong preferences:

1. Do not ship the shell completions.
2. Run autoPatchelf in another phase.
3. Use a `patchPhase` that does everything in the correct order.

Anyone?
