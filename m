From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: re-pack, switch from bash to go
Date: Sat, 13 Jun 2020 00:27:45 +0000
Message-ID: <90198.rc439688086@nixpkgs.nixlore.dev>
In-Reply-To: <90198.patch.a89e9a2eecaf@nixpkgs.nixlore.dev>
References: <90198@nixpkgs.nixlore.dev> <90198.patch.a89e9a2eecaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90198#discussion_r439688086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubectx/default.nix b/pkgs/development/tools/kubectx/default.nix
> @@ -13,20 +11,15 @@ stdenv.mkDerivation rec {
> [...]
> +  vendorSha256 = "168hfdc2rfwpz2ls607bz5vsm1aw4brhwm8hmbiq1n1l2dn2dj0y";
>  
> -  installPhase = ''
> +  postInstall = ''
>      mkdir -p $out/bin
>      mkdir -p $out/share/zsh/site-functions
>      mkdir -p $out/share/bash-completion/completions
>      mkdir -p $out/share/fish/vendor_completions.d

you can remove all the shell completion code, and replace it with:
```suggestion
  postInstall = ''
    installShellCompletion completion/*
  '';
```
still get:
```
$ tree ./result/share/
./result/share/
├── bash-completion
│   └── completions
│       ├── kubectx.bash
│       └── kubens.bash
├── fish
│   └── vendor_completions.d
│       ├── kubectx.fish
│       └── kubens.fish
└── zsh
    └── site-functions
        ├── _kubectx
        └── _kubens
```
```
