From: "lrewega" <lrewega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.0.0-rc11 -> 1.0.0-rc12
Date: Thu, 03 Feb 2022 05:27:57 +0000
Message-ID: <157929.rc798222102@nixpkgs.nixlore.dev>
In-Reply-To: <157929.patch.7fbf10b51942@nixpkgs.nixlore.dev>
References: <157929@nixpkgs.nixlore.dev> <157929.patch.7fbf10b51942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157929#discussion_r798222102
X-GitHub-Login: lrewega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -26,11 +27,12 @@ buildGoModule rec {
> [...]
>  
> -  nativeBuildInputs = [ protobuf ];
> +  nativeBuildInputs = [ protobuf installShellFiles ];
>    # Required for TestGitCloner
>    checkInputs = [ git ];
>  
>    ldflags = [ "-s" "-w" ];
> +  tags = [ "-trimpath" ];

I believe `-trimpath` is the default for `buildGoModule`, and also this isn't a valid build tag.
