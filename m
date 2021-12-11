From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Sat, 11 Dec 2021 19:03:59 +0000
Message-ID: <110762.rc767183941@nixpkgs.nixlore.dev>
In-Reply-To: <110762.rc752183370@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.rc752183370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r767183941
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/fzf-zsh/default.nix b/pkgs/shells/zsh/fzf-zsh/default.nix
> @@ -23,8 +23,11 @@ stdenv.mkDerivation rec {
>  
>    dontBuild = true;
>  
> +  outputs = [ "out" "interactiveShellInit_zsh"];
> +
>    installPhase = ''
>      install -Dm0644 fzf-zsh.plugin.zsh $out/share/zsh/plugins/fzf-zsh/fzf-zsh.plugin.zsh
> +    install -Dm0644 fzf-zsh.plugin.zsh $interactiveShellInit_zsh

As for extensibility, you just have to add to the lists in the imports in https://github.com/NixOS/nixpkgs/blob/a4e97999decd694aba59773ae384d030a97e08e0/nixos/modules/config/shells-pkgs.nix#L71
