From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Wed, 24 Nov 2021 08:59:41 +0000
Message-ID: <110762.rc755825311@nixpkgs.nixlore.dev>
In-Reply-To: <110762.rc752183370@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.rc752183370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r755825311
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

I've chosen this design for a couple of reason:

1. It allow users of, say, zsh to not pay for fish plugins
2. It allows `programs,zsh,shellPkgs` to contain only packages with zsh plugins
3. In the immediate future I intend to create (either here or on home-manager) a module that allows me to manage zsh plugins to be loaded and managed by zplugin to improve parsing even further.
4. Especially point 3 require IFD with your design

In short I need to filter plugins by shell without IFD and I can't do that with per shell subdirs
