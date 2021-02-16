From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: fix singleton expansion in shell init
Date: Tue, 16 Feb 2021 19:00:23 +0000
Message-ID: <113232.rc577064432@nixpkgs.nixlore.dev>
In-Reply-To: <113232.rc576636942@nixpkgs.nixlore.dev>
References: <113232@nixpkgs.nixlore.dev> <113232.rc576636942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113232#discussion_r577064432
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/wrapper.nix b/pkgs/shells/fish/wrapper.nix
> @@ -14,12 +14,12 @@ let
> [...]
>  
>  in writeShellScriptBin "fish" ''
>    ${fish}/bin/fish --init-command "
>      set --prepend fish_complete_path ${escapeShellArgs complPath}
>      set --prepend fish_function_path ${escapeShellArgs funcPath}
> -    for c in {${concatStringsSep "," safeConfPath}}/*; source $c; end
> +    set --local fish_conf_source_path ${escapeShellArgs confPath}
> +    for c in $fish_conf_source_path/*; source $c; end

I had the same question and had to run it myself to totally understand:

```
$ mkdir a b c d e
$ touch a/1 b/2 c/3 d/4 e/5
$ set --local test a b c d e
$ for c in $test/*; echo $c; end
a/1
b/2
c/3
d/4
e/5
```
