From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-forgit: 22.11.0 -> 22.12.0
Date: Mon, 12 Dec 2022 09:53:48 +0000
Message-ID: <205148.rc1045609937@nixpkgs.nixlore.dev>
In-Reply-To: <205148.patch.d7c4e4ff63f9@nixpkgs.nixlore.dev>
References: <205148@nixpkgs.nixlore.dev> <205148.patch.d7c4e4ff63f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205148#discussion_r1045609937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-forgit/default.nix b/pkgs/shells/zsh/zsh-forgit/default.nix
> @@ -1,28 +1,44 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/git-forgit \
> +      --prefix PATH : ${with pkgs; lib.makeBinPath (
> +        [fzf git]
> +      )}
>    '';

```suggestion
    wrapProgram $out/bin/git-forgit \
      --prefix PATH : ${lib.makeBinPath [ fzf git ]}

    runHook postInstall
  '';
```
