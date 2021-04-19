From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Mon, 19 Apr 2021 16:09:22 +0000
Message-ID: <119852.rc615983215@nixpkgs.nixlore.dev>
In-Reply-To: <119852.patch.41f00c89185c@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev> <119852.patch.41f00c89185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#discussion_r615983215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    $out/bin/himalaya completion bash > $out/completions/himalaya.bash
> +    installShellCompletion --bash $out/completions/himalaya.bash
> +
> +    $out/bin/himalaya completion fish > $out/completions/himalaya.fish
> +    installShellCompletion --fish $out/completions/himalaya.fish
> +
> +    $out/bin/himalaya completion zsh > $out/completions/_himalaya
> +    installShellCompletion --zsh $out/completions/_himalaya

```suggestion
    installShellCompletion --bash <($out/bin/himalaya completion bash) \
      --fish <($out/bin/himalaya completion fish) \
      --zsh <($out/bin/himalaya completion zsh)
```
