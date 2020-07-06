From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.1.1 -> 1.2.0
Date: Mon, 06 Jul 2020 11:02:26 +0000
Message-ID: <92375.c654165186@nixpkgs.nixlore.dev>
In-Reply-To: <92375@nixpkgs.nixlore.dev>
References: <92375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92375#issuecomment-654165186
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another new 1password release. Release notes state that bash and zsh completion is added, though you have to manually enable it as per their help section. (`source <(op completion bash)` for bash, `eval "$(op _completion zsh)"; compdef _op op` for zsh). Not sure if we can automate this.
>
> In `postInstall` do (untested):
>
> ```
> $out/bin/op completion bash > op.bash
> $out/bin/op completion zsh > op.zsh
> installShellCompletion op.{bash,zsh}
> ```
>
> To get `installShellCompletion`, put `installShellFiles` in `nativeBuildInputs`.

Thank you, was not aware this was a thing. Not sure how i can test this though, usually i just build my changes with `nix-build`, however this doesn't seem to enable the completion.
