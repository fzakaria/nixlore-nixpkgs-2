From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sat, 12 Nov 2022 05:27:22 +0000
Message-ID: <197613.rc1020678023@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1020677211@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1020677211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1020678023
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      --bash <($out/bin/coder completion bash) \
> +      --zsh <($out/bin/coder completion zsh)
> +
> +    wrapProgram $out/bin/coder --prefix PATH : ${lib.makeBinPath [ pkgs.terraform ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Software development on any infrastructure";

I think `meta.description` should be one line. There is also `meta.longDescription` which can be arbitrarily long.

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
