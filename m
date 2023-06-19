From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: patch `bc` dependency in fzf-tmux
Date: Mon, 19 Jun 2023 14:24:03 +0000
Message-ID: <237365.rc1234136712@nixpkgs.nixlore.dev>
In-Reply-To: <237365.patch.89f671716a4a@nixpkgs.nixlore.dev>
References: <237365@nixpkgs.nixlore.dev> <237365.patch.89f671716a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237365#discussion_r1234136712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -64,6 +66,7 @@ buildGoModule rec {
>  
>    postInstall = ''
>      install bin/fzf-tmux $out/bin
> +    wrapProgram $out/bin/fzf-tmux --prefix PATH : "${lib.makeBinPath [ bc ]}"

bc is just used here https://github.com/junegunn/fzf/blob/master/bin/fzf-tmux#L183 so patching would probably be a better idea
