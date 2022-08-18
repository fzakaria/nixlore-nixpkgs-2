From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Thu, 18 Aug 2022 19:47:54 +0000
Message-ID: <178002.rc949534727@nixpkgs.nixlore.dev>
In-Reply-To: <178002.rc948423333@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.rc948423333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r949534727
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorSha256 = "sha256-PrslSjWkiLJiHnJFuIz2+RU7S446ahcf31nQ6GYfAhU=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

Well, not really hard-required, but why break cross-compilation when it can be supported from the start.

And, yes, the cross-compiled package will have a different output, but it cannot really be avoided, if to generate the completion you need to run the compiled `$out/bin/mangal` binary. I am kinda confused why you say it works.
