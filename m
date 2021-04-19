From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcp: 0.7.0 -> 0.8.1
Date: Mon, 19 Apr 2021 17:18:34 +0000
Message-ID: <119880.rc616034479@nixpkgs.nixlore.dev>
In-Reply-To: <119880.patch.7aecbba1789d@nixpkgs.nixlore.dev>
References: <119880@nixpkgs.nixlore.dev> <119880.patch.7aecbba1789d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119880#discussion_r616034479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qrcp/default.nix b/pkgs/tools/networking/qrcp/default.nix
> @@ -5,19 +5,27 @@
> [...]
>    subPackages = [ "." ];
>  
> +  postInstall = ''
> +    # generate completion scripts for qrcp
> +    mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
> +    $out/bin/qrcp completion bash > "$out/share/bash-completion/completions/qrcp"
> +    $out/bin/qrcp completion fish > "$out/share/fish/vendor_completions.d/qrcp.fish"
> +    $out/bin/qrcp completion zsh  > "$out/share/zsh/site-functions/_qrcp"

```suggestion
    installShellCompletion --bash <($out/bin/qrcp completion bash)
    installShellCompletion --fish ($out/bin/qrcp completion fish)
    installShellCompletion --zsh ($out/bin/qrcp completion zsh)
```
