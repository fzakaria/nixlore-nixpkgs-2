From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: add module; iay: add myself as a maintainer
Date: Mon, 26 Dec 2022 17:20:24 +0000
Message-ID: <207797.rc1057302616@nixpkgs.nixlore.dev>
In-Reply-To: <207797.patch.93224c214eb3@nixpkgs.nixlore.dev>
References: <207797@nixpkgs.nixlore.dev> <207797.patch.93224c214eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207797#discussion_r1057302616
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
> @@ -0,0 +1,37 @@
> [...]
> +    programs.bash.promptInit = ''
> +      if [[ $TERM != "dumb" && (-z $INSIDE_EMACS || $INSIDE_EMACS == "vterm") ]]; then
> +        PS1='$(iay ${optionalString cfg.minimalPrompt "-m"})'
> +      fi
> +    '';
> +
> +    programs.zsh.promptInit = ''
> +      if [[ $TERM != "dumb" && (-z $INSIDE_EMACS || $INSIDE_EMACS == "vterm") ]]; then

```suggestion
      if [[ "${TERM}" != 'dumb' && (-z "${INSIDE_EMACS}" || "${INSIDE_EMACS} == 'vterm') ]]; then
```
