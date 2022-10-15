From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Sat, 15 Oct 2022 07:39:53 +0000
Message-ID: <195551.rc996268828@nixpkgs.nixlore.dev>
In-Reply-To: <195551.rc996112764@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev> <195551.rc996112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#discussion_r996268828
X-GitHub-Login: onny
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

Sorry, what does this mean exactly?
