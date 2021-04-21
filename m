From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Wed, 21 Apr 2021 15:43:17 +0000
Message-ID: <119816.rc617667779@nixpkgs.nixlore.dev>
In-Reply-To: <119816.patch.f36aca9e821a@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev> <119816.patch.f36aca9e821a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#discussion_r617667779
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
> @@ -20,21 +35,19 @@ stdenv.mkDerivation rec {
> [...]
> -    install -Dm555 misc/auto-completion/fish/nnn.fish -t $out/share/fish/vendor_completions.d
> +    installShellCompletion --bash --name nnn.bash misc/auto-completion/bash/nnn-completion.bash
> +    installShellCompletion --fish misc/auto-completion/fish/nnn.fish
> +    installShellCompletion --zsh misc/auto-completion/zsh/_nnn
>  
> -    wrapProgram $out/bin/nnn \
> -      --prefix PATH : ${lib.makeBinPath [ archivemount atool fzf libarchive rclone sshfs unzip vlock ]}
> +    wrapProgram $out/bin/nnn --prefix PATH : ${binPath}

```suggestion
    wrapProgram $out/bin/nnn --prefix PATH : "$binPath"
```
