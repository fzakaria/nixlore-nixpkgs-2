From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trashy: Generate and install man page
Date: Mon, 27 Nov 2023 16:39:12 +0000
Message-ID: <260782.rc1406444442@nixpkgs.nixlore.dev>
In-Reply-To: <260782.patch.5cd96de1e4b3@nixpkgs.nixlore.dev>
References: <260782@nixpkgs.nixlore.dev> <260782.patch.5cd96de1e4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260782#discussion_r1406444442
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trashy/default.nix b/pkgs/tools/misc/trashy/default.nix
> @@ -17,7 +17,10 @@ rustPlatform.buildRustPackage rec {
>      installShellCompletion --cmd trash \
>        --bash <($out/bin/trash completions bash) \
>        --fish <($out/bin/trash completions fish) \
> -      --zsh <($out/bin/trash completions zsh) \
> +      --zsh <($out/bin/trash completions zsh)
> +    $out/bin/trash manpage > trash.1
> +    cp trash.1 trashy.1
> +    installManPage trash.1 trashy.1

Considering https://github.com/oberblastmeister/trashy/pull/106 is merged, will this work?
```suggestion
    $out/bin/trash manpage > trashy.1
    installManPage trashy.1
```
