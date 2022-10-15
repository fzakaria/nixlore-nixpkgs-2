From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Sat, 15 Oct 2022 12:49:13 +0000
Message-ID: <195551.rc996302378@nixpkgs.nixlore.dev>
In-Reply-To: <195551.rc996112764@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev> <195551.rc996112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#discussion_r996302378
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitsign/default.nix b/pkgs/tools/security/gitsign/default.nix
> @@ -1,19 +1,28 @@
> [...]
> +
> +  buildInputs = [ gitMinimal ];
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    ldflags = [ "-s" "-w" "-buildid=" "-X github.com/sigstore/gitsign/pkg/version.gitVersion=${version}" ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/gitsign --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}

Yes, I would avoid wrapping Git., but it is not wrong to wrap.

My ideas, why I would not wrap:
1. Git is only a runtime dependency, not a build time. Rebuild of Git leads to a rebuild of package gitsign.
2. Git and Nvim are interactive user tools not libraries. When a user want to use Git, the user has to install it anyway.
3. When we wrap scripts in gitsign, did we found all parts to wrap? If we missed one, then it is hard to find a possible issue.
