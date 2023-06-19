From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: patch `bc` dependency in fzf-tmux
Date: Mon, 19 Jun 2023 15:50:17 +0000
Message-ID: <237365.rc1234233595@nixpkgs.nixlore.dev>
In-Reply-To: <237365.rc1234136712@nixpkgs.nixlore.dev>
References: <237365@nixpkgs.nixlore.dev> <237365.rc1234136712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237365#discussion_r1234233595
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -64,6 +66,7 @@ buildGoModule rec {
>  
>    postInstall = ''
>      install bin/fzf-tmux $out/bin
> +    wrapProgram $out/bin/fzf-tmux --prefix PATH : "${lib.makeBinPath [ bc ]}"

Replaced it with a `substituteInPlace`
```diff
--- /home/msfjarvis/.nix-profile/bin/fzf-tmux	1970-01-01 05:30:01.000000000 +0530
+++ ./result/bin/fzf-tmux	1970-01-01 05:30:01.000000000 +0530
@@ -180,7 +180,7 @@
 envs="export TERM=$TERM "
 if [[ "$opt" =~ "-E" ]]; then
   tmux_version=$(tmux -V | sed 's/[^0-9.]//g')
-  if [[ $(awk '{print ($1 > 3.2)}' <<< "$tmux_version" 2> /dev/null || bc -l <<< "$tmux_version > 3.2") = 1 ]]; then
+  if [[ $(awk '{print ($1 > 3.2)}' <<< "$tmux_version" 2> /dev/null || /nix/store/fqba9jy3d6f2p67qhdmbdfmvpmrvyx1x-bc-1.07.1/bin/bc -l <<< "$tmux_version > 3.2") = 1 ]]; then
     FZF_DEFAULT_OPTS="--border $FZF_DEFAULT_OPTS"
     opt="-B $opt"
   elif [[ $tmux_version = 3.2 ]]; then
```
