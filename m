From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Thu, 18 Nov 2021 12:13:50 +0000
Message-ID: <110762.rc752183370@nixpkgs.nixlore.dev>
In-Reply-To: <110762.patch.d0bacbb9597a@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.patch.d0bacbb9597a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r752183370
X-GitHub-Login: SuperSandro2000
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

I think it would be a better design to only have the interactiveShellInit output and subdirectories for bash, fish and zsh. This would also be easier to extend.
