From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discrete-scroll: cleanup
Date: Wed, 27 Jan 2021 17:18:19 +0000
Message-ID: <110948.rc565489384@nixpkgs.nixlore.dev>
In-Reply-To: <110948.patch.c2509adac4dd@nixpkgs.nixlore.dev>
References: <110948@nixpkgs.nixlore.dev> <110948.patch.c2509adac4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110948#discussion_r565489384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/discrete-scroll/default.nix b/pkgs/os-specific/darwin/discrete-scroll/default.nix
> @@ -22,15 +21,15 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/bin
> -    cp ./dc $out/bin/discretescroll
> +    mkdir -p "$out/bin"
> +    cp ./dc "$out/bin/discretescroll"
>    '';
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with stdenv.lib; {
```

This is deprecated by recent contributing change.
