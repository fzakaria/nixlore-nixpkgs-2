From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 13:47:28 +0000
Message-ID: <179467.rc909657589@nixpkgs.nixlore.dev>
In-Reply-To: <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909657589
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ldflags+=" -X 'github.com/fastly/cli/pkg/revision.GoVersion=$(go version)'"
> +  '';
> +
> +  postInstall = ''
> +    HOME=/tmp $out/bin/fastly --completion-script-bash > fastly.bash
> +    HOME=/tmp $out/bin/fastly --completion-script-zsh > fastly.zsh
> +    installShellCompletion fastly.{bash,zsh}
> +  '';

```suggestion
  postInstall = ''
    export HOME="$(mktemp -d)"
    installShellCompletion --cmd fastly \
      --bash <($out/bin/fastly --completion-script-bash) \
      --zsh <($out/bin/fastly --completion-script-zsh)
  '';
```
it's typically a bit safer to use `mktemp -d` than using `/tmp` directly. the rest of the change is pretty optional

are the completions now working on both platforms? I think I saw a mention of some issues before
