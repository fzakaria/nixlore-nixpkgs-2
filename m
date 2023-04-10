From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fzf: add ohMyZsh integration
Date: Mon, 10 Apr 2023 19:44:24 +0000
Message-ID: <225341.rc1162027983@nixpkgs.nixlore.dev>
In-Reply-To: <225341.patch.3c76624c7037@nixpkgs.nixlore.dev>
References: <225341@nixpkgs.nixlore.dev> <225341.patch.3c76624c7037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225341#discussion_r1162027983
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
> @@ -11,17 +12,21 @@ in {
> [...]
>      '';
>  
> -    programs.zsh.interactiveShellInit = optionalString cfg.fuzzyCompletion ''
> -      source ${pkgs.fzf}/share/fzf/completion.zsh
> -    '' + optionalString cfg.keybindings ''
> -      source ${pkgs.fzf}/share/fzf/key-bindings.zsh
> -    '';
> +    programs.zsh.interactiveShellInit = lib.optionalString (!config.programs.zsh.ohMyZsh.enable)

for consistency, either this should be just `optionalString`, or the other occurances should be replaced with `lib.optionalString`.
