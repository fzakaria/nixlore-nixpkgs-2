From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Fri, 14 Oct 2022 20:24:57 +0000
Message-ID: <195551.rc996112764@nixpkgs.nixlore.dev>
In-Reply-To: <195551.patch.5f35f701b7bd@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev> <195551.patch.5f35f701b7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#discussion_r996112764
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

git should be used from its environment like it is expected by Nix.
