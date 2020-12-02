From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: misc fixes
Date: Wed, 02 Dec 2020 00:57:42 +0000
Message-ID: <105619.rc533823495@nixpkgs.nixlore.dev>
In-Reply-To: <105619.rc533822152@nixpkgs.nixlore.dev>
References: <105619@nixpkgs.nixlore.dev> <105619.rc533822152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105619#discussion_r533823495
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
> @@ -41,39 +46,46 @@ stdenv.mkDerivation rec {
> [...]
>    postBuild = ''
>      ./hack/update-generated-docs.sh
>      (cd build/pause && cc pause.c -o pause)
>    '';
>  
>    installPhase = ''
> -    mkdir -p "$out/bin" "$out/share/bash-completion/completions" "$out/share/zsh/site-functions" "$man/share/man" "$pause/bin"
> +    for p in $WHAT; do

`WHAT` is from the upstream makefile. 

```
  WHAT = lib.concatStringsSep " " ([
    "cmd/kubeadm"
    "cmd/kubectl"
  ] ++ components);
```

https://github.com/kubernetes/kubernetes/blob/c98f6bf30890f2c5826067ae50cfc36958106e68/build/root/Makefile#L80
