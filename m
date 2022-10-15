From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Sat, 15 Oct 2022 07:40:23 +0000
Message-ID: <195551.rc996268879@nixpkgs.nixlore.dev>
In-Reply-To: <195551.rc996112764@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev> <195551.rc996112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#discussion_r996268879
X-GitHub-Login: LeSuisse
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

So you recommend to not wrap gitsign with Git?

I find it a bit strange since in this situation it is a dependency like any other. They were using `go-git` until now but have been forced to call the git binary in order to mitigate some issues.
