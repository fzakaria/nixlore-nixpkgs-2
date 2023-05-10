From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Wed, 10 May 2023 14:14:41 +0000
Message-ID: <230188.rc1189978898@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1189167721@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1189167721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1189978898
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -1,12 +1,16 @@
> [...]
>    nodeDependencies = (import ./node-composition.nix {
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
> -  }).nodeDependencies;
> +  }).nodeDependencies.override {
> +    nativeBuildInputs = [ pkg-config ];
> +    buildInputs = [ pixman cairo pango ];
> +  };

I'm completely baffled. I removed these lines and like you said it built just fine. On my other system I spent at least one or two hours to figure out how to make it build again, and now it just works... :S
(sorry for the commits spam, I rebased to master before testing again)
